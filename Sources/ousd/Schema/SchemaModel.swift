/* ----------------------------------------------------------------
 * :: :  O  P  E  N  U  S  D  :                                  ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org.
 *
 *                   Copyright (C) 2016 Pixar. All Rights Reserved.
 *                              Copyright (C) 2024 Wabi Foundation.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

import Foundation

/// how a usd value type is spelled in swift.
struct SchemaValueType
{
  /// the case of `Sdf.ValueTypeNameType`.
  let name: String
  /// the swift type, nil for types that hold no value.
  let swift: String?
  /// what comes after `Vt.` in the name of its array.
  let array: String?

  static let all: [String: SchemaValueType] = {
    var types: [String: SchemaValueType] = [
      "bool": .init(name: "bool", swift: "Bool", array: "Bool"),
      "uchar": .init(name: "uChar", swift: "UInt8", array: "UChar"),
      "int": .init(name: "int", swift: "Int32", array: "Int"),
      "uint": .init(name: "uInt", swift: "UInt32", array: "UInt"),
      "int64": .init(name: "int64", swift: "Int64", array: "Int64"),
      "uint64": .init(name: "uInt64", swift: "UInt64", array: "UInt64"),
      "half": .init(name: "half", swift: "Gf.Half", array: "Half"),
      "float": .init(name: "float", swift: "Float", array: "Float"),
      "double": .init(name: "double", swift: "Double", array: "Double"),
      "timecode": .init(name: "timeCode", swift: "Gf.TimeCode", array: "TimeCode"),
      "string": .init(name: "string", swift: "String", array: nil),
      "token": .init(name: "token", swift: "Tf.Token", array: "Token"),
      "asset": .init(name: "asset", swift: "Sdf.AssetPath", array: "AssetPath"),
      "pathExpression": .init(name: "pathExpression", swift: "Sdf.PathExpression", array: nil),
      "opaque": .init(name: "opaque", swift: nil, array: nil),
      "group": .init(name: "group", swift: nil, array: nil),
      "frame4d": .init(name: "frame4d", swift: "Gf.Matrix4d", array: "Matrix4d"),
    ]

    let precisions = ["h": "half", "f": "float", "d": "double"]

    for size in 2 ... 4
    {
      types["int\(size)"] = .init(name: "int\(size)", swift: "Gf.Vec\(size)i", array: "Vec\(size)i")
      types["matrix\(size)d"] = .init(name: "matrix\(size)d", swift: "Gf.Matrix\(size)d", array: "Matrix\(size)d")

      for (letter, word) in precisions
      {
        let vector = "Vec\(size)\(letter)"
        types["\(word)\(size)"] = .init(name: "\(word)\(size)", swift: "Gf.\(vector)", array: vector)

        let roles = [2: ["texCoord"], 3: ["point", "vector", "normal", "color", "texCoord"], 4: ["color"]]

        for role in roles[size]!
        {
          types["\(role)\(size)\(letter)"] = .init(name: "\(role)\(size)\(letter)", swift: "Gf.\(vector)", array: vector)
        }
      }
    }

    for letter in precisions.keys
    {
      types["quat\(letter)"] = .init(name: "quat\(letter)", swift: "Gf.Quat\(letter)", array: "Quat\(letter)")
    }

    return types
  }()
}

/// one attribute or relationship of a schema.
struct SchemaProperty
{
  let name: String
  /// the parts of the name between its colons, without the ones an instance's name comes with.
  let path: [String]
  /// what openusd calls it in c++, which the types of its values are named after.
  let apiName: String
  let type: String
  let isUniform: Bool
  let fallback: UsdaValue?
  let allowedTokens: [String]
  let doc: String

  /// how it is told apart from the other properties of its schema.
  var key: String { path.joined(separator: "_") }
  var namespace: [String] { path.dropLast() }
  var isRelationship: Bool { type == "rel" }
  var isArray: Bool { type.hasSuffix("[]") }
  var valueType: SchemaValueType? { SchemaValueType.all[type.replacingOccurrences(of: "[]", with: "")] }
}

/// one schema class.
final class SchemaClass
{
  enum Kind
  {
    case concrete
    case abstract
    case singleApply
    case multipleApply
    case nonApplied
  }

  let schemaName: String
  let className: String
  let library: String
  let kind: Kind
  let parentName: String?
  let builtins: [(schema: String, instance: String?)]
  /// what the names of its properties start with, when it can be applied many times.
  let prefix: String
  let properties: [SchemaProperty]
  /// the properties of other schemas it only gives another fallback.
  let overrides: Set<String>
  let doc: String

  weak var parent: SchemaClass?

  /// whether other schemas share its properties, which they do through a protocol.
  var isShared = false

  var isAPI: Bool { kind != .concrete && kind != .abstract }
  var cxxName: String { library + className }
  var swiftName: String { "\(library).\(className)" }
  var protocolName: String { "\(library).\(className)Schema" }

  init(_ prim: UsdaPrim, library: String)
  {
    let custom = prim.metadata["customData"]
    let prefix = custom?["propertyNamespacePrefix"]?.text

    self.library = library
    self.prefix = prefix ?? ""
    schemaName = prim.name
    className = custom?["className"]?.text ?? prim.name
    doc = prim.metadata["doc"]?.text ?? ""
    parentName = prim.metadata["inherits"]?.texts.first.map { String($0.dropFirst()) }

    builtins = (prim.metadata["apiSchemas"]?.texts ?? []).map
    { name in
      let parts = name.split(separator: ":", maxSplits: 1).map(String.init)

      return (parts[0], parts.count > 1 ? parts[1] : nil)
    }

    if prim.name.hasSuffix("API")
    {
      kind = switch custom?["apiSchemaType"]?.text
      {
        case "multipleApply": .multipleApply
        case "nonApplied": .nonApplied
        default: .singleApply
      }
    }
    else
    {
      kind = prim.type == nil ? .abstract : .concrete
    }

    let isMultiple = kind == .multipleApply

    overrides = Set(prim.properties.filter { $0.metadata["customData"]?["apiSchemaOverride"] != nil }.map(\.name))

    properties = prim.properties.compactMap
    { property in
      let custom = property.metadata["customData"]
      let apiName = custom?["apiName"]?.text

      // an override only changes the fallback of another schema
      if custom?["apiSchemaOverride"] != nil { return nil }

      var name = property.name
      let path = name == "__INSTANCE_NAME__" ? [String(prefix!.split(separator: ":").last!)] : name.split(separator: ":").map(String.init)

      if isMultiple
      {
        name = name == "__INSTANCE_NAME__" ? "\(prefix!):__INSTANCE_NAME__" : "\(prefix!):__INSTANCE_NAME__:\(name)"
      }

      return SchemaProperty(name: name,
                            path: path,
                            apiName: SchemaName.camel(apiName.flatMap { $0.isEmpty ? nil : $0 } ?? path.joined(separator: ":")),
                            type: property.type,
                            isUniform: property.isUniform,
                            fallback: property.value,
                            allowedTokens: property.metadata["allowedTokens"]?.texts ?? [],
                            doc: property.metadata["doc"]?.text ?? "")
    }
  }
}

enum SchemaName
{
  static let keywords: Set = ["default", "in", "extension", "operator", "case", "class", "self", "init", "none",
                              "repeat", "switch", "where", "as", "is", "any", "some", "true", "false", "nil",
                              "public", "private", "static", "let", "var", "func", "import", "return", "super",
                              "for", "while", "if", "else", "do", "try", "throw", "guard", "break", "continue"]

  /// joins the parts of a name, `inputs:shaping:focus` becomes `inputsShapingFocus`.
  static func camel(_ name: String) -> String
  {
    let parts = name.split { !$0.isLetter && !$0.isNumber && $0 != "_" }.map(String.init)

    guard let first = parts.first else { return "empty" }

    let joined = lowered(first) + parts.dropFirst().map { $0.prefix(1).uppercased() + $0.dropFirst() }.joined()

    return joined.first!.isNumber ? "_" + joined : joined
  }

  static func upper(_ name: String) -> String
  {
    name.prefix(1).uppercased() + name.dropFirst()
  }

  /// lowers the capitals a name starts with, `LODRootAPI` becomes `lodRootAPI`.
  static func lowered(_ name: String) -> String
  {
    let run = name.prefix { $0.isUppercase }

    if run.count <= 1 || run.count == name.count
    {
      return run.lowercased() + name.dropFirst(run.count)
    }

    // the last capital starts the next word
    return run.dropLast().lowercased() + name.dropFirst(run.count - 1)
  }

  static func escaped(_ name: String) -> String
  {
    keywords.contains(name) ? "`\(name)`" : name
  }
}

/// every schema of every library, and how they relate.
struct SchemaModel
{
  var classes: [SchemaClass] = []
  var byName: [String: SchemaClass] = [:]
  var libraries: [String] = []

  /// every token a library declares and its text, read from its `tokens.cpp`.
  var tokens: [String: [(name: String, text: String)]] = [:]

  /// what `openusd` calls its libraries, `UsdSemantics` spells its own in lower case.
  init(packages: URL) throws
  {
    let files = FileManager.default

    for package in try files.contentsOfDirectory(atPath: packages.path).sorted() where package.hasPrefix("usd_")
    {
      let sources = packages.appendingPathComponent(package).appendingPathComponent("Sources")

      for library in (try? files.contentsOfDirectory(atPath: sources.path).sorted()) ?? []
      {
        let schema = sources.appendingPathComponent("\(library)/Resources/schema.usda")

        guard files.fileExists(atPath: schema.path) else { continue }

        libraries.append(library)

        for prim in try UsdaParser.parse(String(contentsOf: schema, encoding: .utf8))
          where prim.name != "GLOBAL" && prim.name != "APISchemaBase"
        {
          let schemaClass = SchemaClass(prim, library: library)
          classes.append(schemaClass)
          byName[prim.name] = schemaClass
        }

        let source = sources.appendingPathComponent("\(library)/tokens.cpp")

        if let text = try? String(contentsOf: source, encoding: .utf8)
        {
          tokens[library] = text.split(separator: "\n").compactMap
          { line in
            // each one is built as `name("text", TfToken::Immortal),`
            let parts = line.components(separatedBy: "\"")

            guard parts.count == 3, parts[0].hasSuffix("("), parts[2].hasPrefix(", TfToken::Immortal)") else { return nil }

            return (parts[0].dropLast().trimmingCharacters(in: .whitespaces), parts[1])
          }
        }
      }
    }

    for schemaClass in classes
    {
      schemaClass.parent = schemaClass.parentName.flatMap { byName[$0] }
      schemaClass.parent?.isShared = true

      for builtin in schemaClass.builtins where builtin.instance == nil
      {
        byName[builtin.schema]?.isShared = true
      }
    }
  }

  /// the schemas a class takes properties from, nearest first.
  func bases(of schemaClass: SchemaClass) -> [SchemaClass]
  {
    let builtins = schemaClass.builtins.filter { $0.instance == nil }.compactMap { byName[$0.schema] }

    return [schemaClass.parent].compactMap(\.self).filter { $0.schemaName != "Typed" } + builtins
  }

  /// every property a class already has from the schemas it builds on, by name, and who declares it.
  func inherited(by schemaClass: SchemaClass) -> [String: [(owner: SchemaClass, property: SchemaProperty)]]
  {
    var found: [String: [(owner: SchemaClass, property: SchemaProperty)]] = [:]
    var seen: Set<String> = []

    func visit(_ base: SchemaClass)
    {
      guard seen.insert(base.schemaName).inserted else { return }

      for property in base.properties
      {
        found[property.name, default: []].append((base, property))
      }

      bases(of: base).forEach(visit)
    }

    bases(of: schemaClass).forEach(visit)

    return found
  }
}
