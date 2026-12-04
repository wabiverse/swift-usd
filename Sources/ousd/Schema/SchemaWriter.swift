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

/// writes the swift side of every schema.
struct SchemaWriter
{
  let model: SchemaModel

  /// properties that were left without a typed accessor, and why.
  private(set) var skipped: [String] = []

  static let header = """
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

  // generated from the openusd schemas by `swift run ousd schemas`, edits here are lost

  """

  init(model: SchemaModel)
  {
    self.model = model
  }

  /* ----- files. ----- */

  mutating func schemas(of library: String) -> String
  {
    let classes = model.classes.filter { $0.library == library }

    var others: Set = ["Gf", "Sdf", "Tf", "Usd", "Vt"]
    others.insert(library)

    var text = Self.header + "\n#if canImport(\(library))\n"
    text += others.sorted().map { "  import \($0)\n" }.joined()
    text += "#else\n  import OpenUSD\n#endif\n"

    for schemaClass in classes
    {
      text += "\n" + self.schema(schemaClass)
    }

    return text
  }

  /// names with colons are left to the schemas, which spell them with dots.
  func tokens(of library: String) -> String?
  {
    let cases = words(of: library)

    if cases.isEmpty { return nil }

    // a word many libraries have is one token, the first one to have it writes it for all of them
    let order = Self.firstWords + model.libraries.filter { !Self.firstWords.contains($0) }
    let taken = Set(order.prefix { $0 != library }.flatMap { words(of: $0).map(\.name) }).union(Self.writtenWords)
    let texts = Dictionary((model.tokens[library] ?? []).map { ($0.name, $0.text) }) { first, _ in first }

    // a word that stands for another one, like `renderContext` for `ri`, only makes sense next to its library
    let shared = cases.filter
    { word in
      !taken.contains(word.name) && (Self.firstWords.contains(library) || texts[word.cxx]?.lowercased() == word.cxx.lowercased())
    }
    .map(\.name)

    return Self.header + """

    #if canImport(\(library))
      import \(library)
      import Tf
    #else
      import OpenUSD
    #endif

    /// the tokens are built once, and shared.
    private struct StaticData: @unchecked Sendable
    {
      static let shared = StaticData()

      let tokens = Pixar.\(library)TokensType()
    }

    public extension \(library)
    {
      /// The words the \(library) library uses, the names of properties are on the schemas, like `\(example(of: library))`.
      enum Tokens: CaseIterable
      {
    \(cases.map { "    case \(SchemaName.escaped($0.name))" }.joined(separator: "\n"))

        public var token: Tf.Token
        {
          switch self
          {
    \(cases.map { "        case .\($0.name): StaticData.shared.tokens.\(SchemaName.escaped($0.cxx))" }.joined(separator: "\n"))
          }
        }

        public func getToken() -> Tf.Token
        {
          token
        }
      }
    }
    \(shared.isEmpty ? "" : """

    public extension Tf.Token
    {
    \(shared.map { "  nonisolated(unsafe) static let \(SchemaName.escaped($0)) = \(library).Tokens.\($0).token" }.joined(separator: "\n"))
    }

    """)
    """
  }

  /// the libraries whose words mean what they say on a token of their own, whoever else has them.
  private static let firstWords = ["UsdGeom", "UsdLux", "UsdShade"]

  /// the words that are written by hand next to the code that uses them.
  private static let writtenWords: Set = ["disabled", "sRGB", "openColorIO"]

  private func words(of library: String) -> [(name: String, cxx: String)]
  {
    let properties = Set(model.classes.flatMap(\.properties).map(\.name))
    let prefixes = model.classes.map(\.prefix).filter { !$0.isEmpty }

    let names = (model.tokens[library] ?? []).filter
    { token in
      token.text.contains(":") == false
        || !(properties.contains(token.text) || prefixes.contains { token.text.hasPrefix($0 + ":") } || prefixes.contains(token.text))
    }
    .map(\.name)

    return Self.tokenCases(names, library: library)
  }

  private func example(of library: String) -> String
  {
    let classes = model.classes.filter { $0.library == library }
    let deepest = classes.flatMap { owner in owner.properties.map { (owner, $0) } }.max { $0.1.path.count < $1.1.path.count }

    guard let (owner, property) = deepest else { return "UsdGeom.Sphere.names.radius" }

    return "\(owner.swiftName).names.\(property.path.joined(separator: "."))"
  }

  /// names that were in use before the lists were generated, and have to keep meaning the same token.
  private static let tokenNames: [String: [String: String]] = [
    "UsdGeom": ["Points": "points", "points": "pointsAttr", "none": "none_"],
    "UsdLux": ["Y": "Y", "Z": "Z"],
  ]

  static func tokenCases(_ names: [String], library: String) -> [(name: String, cxx: String)]
  {
    let kept = tokenNames[library] ?? [:]
    var used = Set(names.filter { kept[$0] == nil && SchemaName.lowered($0) == $0 } + kept.values)

    return names.map
    { cxx in
      if let name = kept[cxx] { return (name, cxx) }

      let lowered = SchemaName.lowered(cxx)

      if lowered == cxx { return (cxx, cxx) }

      // a type and an attribute can share a name
      let name = used.insert(lowered).inserted ? lowered : lowered + "Type"

      return (name, cxx)
    }
  }

  /* ----- one schema. ----- */

  private mutating func schema(_ schemaClass: SchemaClass) -> String
  {
    let keys = "\(schemaClass.cxxName)Keys"
    let inherited = model.inherited(by: schemaClass)

    // a property that is declared again only changes its fallback, which openusd resolves
    let properties = schemaClass.properties.filter
    { property in
      !(inherited[property.name] ?? []).contains { $0.property.type == property.type }
    }

    let values = properties.filter { !$0.allowedTokens.isEmpty && !$0.isArray }

    var text = "/* ----- \(schemaClass.schemaName). ----- */\n\n"
    text += "public typealias \(schemaClass.cxxName) = Pixar.\(schemaClass.cxxName)\n\n"
    text += "public extension \(schemaClass.library)\n{\n"
    text += Self.doc(schemaClass.doc, indent: 2)
    text += "  typealias \(schemaClass.className) = \(schemaClass.cxxName)\n"

    if schemaClass.isShared, schemaClass.schemaName != "Typed"
    {
      let bases = model.bases(of: schemaClass).map(\.protocolName)
      let root = schemaClass.isAPI ? "Usd.Schema" : "Usd.TypedSchema"
      let first = schemaClass.isAPI || schemaClass.parent?.schemaName == "Typed" ? [root] : []

      text += "\n  /// What ``\(schemaClass.className)`` shares with the schemas that build on it.\n"
      text += "  protocol \(schemaClass.className)Schema: \((first + bases + namespaces(of: schemaClass)).joined(separator: ", "))\n  {}\n"
    }

    text += "}\n"

    if !values.isEmpty
    {
      text += "\npublic extension \(schemaClass.swiftName)\n{\n"
      text += values.map { tokenValue($0) }.joined(separator: "\n")
      text += "}\n"
    }

    if !properties.isEmpty
    {
      text += "\nprivate enum \(keys)\n{\n"

      for property in properties
      {
        let (type, arguments) = key(property, of: schemaClass)
        text += "  static let \(SchemaName.escaped(property.key)) = \(type)(\(arguments))\n"
      }

      text += "}\n"
    }

    text += "\n" + conformance(schemaClass)

    // every property is written once, where the schema that declares it is
    let holder = schemaClass.isShared ? "Holder: \(schemaClass.protocolName)" : "Holder == \(schemaClass.swiftName)"
    var members: [[String]: [String]] = [:]

    for property in properties
    {
      members[property.namespace, default: []].append("""
      \(Self.doc(property.doc, indent: 2))  var \(SchemaName.escaped(property.path.last!)): \(key(property, of: schemaClass).type)
        {
          \(keys).\(SchemaName.escaped(property.key))
        }

      """)
    }

    for builtin in schemaClass.builtins
    {
      guard let instance = builtin.instance, let applied = model.byName[builtin.schema] else { continue }

      members[applied.prefix.split(separator: ":").map(String.init), default: []].append("""
        /// The \(instance) \(applied.prefix), which is always there.
        var \(SchemaName.escaped(instance)): Usd.InstanceKey<\(applied.swiftName)>
        {
          .init("\(instance)")
        }

      """)
    }

    for namespace in members.keys.sorted(by: { $0.joined(separator: ":") < $1.joined(separator: ":") })
    {
      let type = (["Usd.Properties"] + namespace.map(SchemaName.upper) + ["Keys"]).joined(separator: ".")
      text += "\npublic extension \(type) where \(holder)\n{\n\(members[namespace]!.joined(separator: "\n"))}\n"
    }

    let clashes = inherited.filter
    { name, owners in
      owners.count > 1 && !schemaClass.properties.contains { $0.name == name }
        && !model.bases(of: schemaClass).contains { base in Set(owners.map(\.owner.schemaName)).isSubset(of: lineage(of: base)) }
    }

    for name in clashes.keys.sorted()
    {
      skipped.append("\(schemaClass.swiftName) gets \(name) from \(clashes[name]!.map(\.owner.swiftName).joined(separator: " and "))")
    }

    for property in properties where property.namespace.isEmpty && Self.reserved.contains(property.key)
    {
      skipped.append("\(schemaClass.swiftName).\(property.key) is hidden by a member every schema has")
    }

    return text
  }

  /// what every schema already has, a property with one of these names could not be reached.
  private static let reserved: Set = ["prim", "path", "isValid", "instanceName", "propertyInstance", "attributes", "relationships",
                                      "names", "timeSamples", "at", "apply", "schemaType", "schemaFamily", "schemaVersion"]

  private func lineage(of schemaClass: SchemaClass) -> Set<String>
  {
    model.bases(of: schemaClass).reduce(into: [schemaClass.schemaName]) { $0.formUnion(lineage(of: $1)) }
  }

  /* ----- namespaces. ----- */

  /// the namespaces a schema's own properties are in, without the ones those are in.
  private func paths(of schemaClass: SchemaClass) -> Set<[String]>
  {
    var paths = Set(schemaClass.properties.map(\.namespace))

    for builtin in schemaClass.builtins where builtin.instance != nil
    {
      if let applied = model.byName[builtin.schema] { paths.insert(applied.prefix.split(separator: ":").map(String.init)) }
    }

    // any prim that can be drawn can hold primvars, for the ones below it
    if schemaClass.schemaName == "Imageable" { paths.insert(["primvars"]) }

    return paths.filter { !$0.isEmpty }
  }

  private static func protocolName(_ namespace: [String]) -> String
  {
    "Usd.Namespaces.Has" + namespace.map(SchemaName.upper).joined()
  }

  private func namespaces(of schemaClass: SchemaClass) -> [String]
  {
    let paths = paths(of: schemaClass)

    return paths
      .filter { path in !paths.contains { $0.count > path.count && $0.starts(with: path) } }
      .map(Self.protocolName)
      .sorted()
  }

  /// every namespace the schemas use, and which schemas can look into each.
  func namespaces() -> String
  {
    var all: Set<[String]> = []

    for path in model.classes.flatMap({ paths(of: $0) })
    {
      for count in 1 ... path.count { all.insert(Array(path.prefix(count))) }
    }

    let sorted = all.sorted { $0.joined(separator: ":") < $1.joined(separator: ":") }

    var text = Self.header + "\npublic extension Usd\n{\n  /// Which properties a schema has, by namespace.\n  enum Namespaces\n  {\n"

    text += sorted.map
    { path in
      let parent = path.count > 1 ? Self.protocolName(path.dropLast()) : "Usd.PropertyHolder"

      return "    /// A schema with properties in `\(path.joined(separator: ":"))`.\n    public protocol Has\(path.map(SchemaName.upper).joined()): \(parent)\n    {}\n"
    }
    .joined(separator: "\n")

    text += "  }\n}\n"

    for path in sorted
    {
      let parent = (["Usd.Properties"] + path.dropLast().map(SchemaName.upper)).joined(separator: ".")
      let name = SchemaName.upper(path.last!)

      text += """

      public extension \(parent)
      {
        /// The properties in `\(path.joined(separator: ":"))`.
        struct \(name): Usd.PropertyGroup
        {
          public struct Keys: Sendable
          {
            init() {}
          }

          init() {}

          public var keys: Keys
          {
            Keys()
          }

          public var groups: Self
          {
            self
          }
        }
      }

      public extension \(parent) where Holder: \(Self.protocolName(path))
      {
        var \(SchemaName.escaped(path.last!)): \(name)
        {
          \(name)()
        }
      }

      """
    }

    return text
  }

  private func conformance(_ schemaClass: SchemaClass) -> String
  {
    var protocols: [String] = []

    if schemaClass.schemaName != "Typed"
    {
      protocols = schemaClass.isShared ? [schemaClass.protocolName] : model.bases(of: schemaClass).map(\.protocolName)
    }

    switch schemaClass.kind
    {
      case .concrete: protocols.append("Usd.ConcreteSchema")
      case .abstract: if protocols.isEmpty { protocols.append("Usd.TypedSchema") }
      case .singleApply: protocols.append("Usd.SingleApplySchema")
      case .multipleApply: protocols.append("Usd.MultipleApplySchema")
      case .nonApplied: protocols.append("Usd.APISchema")
    }

    if !schemaClass.isShared { protocols += namespaces(of: schemaClass) }

    var text = "extension \(schemaClass.swiftName): \(protocols.joined(separator: ", "))\n{\n"
    text += "  public static let schemaType = Tf.Token(\"\(schemaClass.schemaName)\")\n"

    if let underscore = schemaClass.schemaName.lastIndex(of: "_"),
       let version = Int(schemaClass.schemaName[schemaClass.schemaName.index(after: underscore)...])
    {
      text += "  public static let schemaFamily = Tf.Token(\"\(schemaClass.schemaName[..<underscore])\")\n"
      text += "  public static let schemaVersion: UInt32 = \(version)\n"
    }

    text += "\n  public var prim: Usd.Prim\n  {\n    GetPrim()\n  }\n"

    switch schemaClass.kind
    {
      case .singleApply:
        text += """

          @discardableResult
          public static func apply(_ prim: Usd.Prim) -> \(schemaClass.swiftName)
          {
            Apply(prim)
          }

        """
      case .multipleApply:
        text += """

          public var instanceName: Tf.Token
          {
            GetName()
          }

          @discardableResult
          public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> \(schemaClass.swiftName)
          {
            Apply(prim, instance)
          }

        """
      default: break
    }

    return text + "}\n"
  }

  /* ----- one property. ----- */

  /// the type that stands for a property, and what one is made from.
  private func key(_ property: SchemaProperty, of schemaClass: SchemaClass) -> (type: String, arguments: String)
  {
    let name = "\"\(property.name)\""

    if property.isRelationship { return ("Usd.RelationshipKey", "name: \(name)") }

    let type = (property.valueType?.name ?? "token") + (property.isArray ? "Array" : "")

    // these hold no value to give back
    guard let swift = swiftType(property, of: schemaClass) else { return ("Usd.OpaqueKey", "\(name), .\(type)") }

    let fallback = property.fallback.flatMap { literal($0, property, swift) }
    let value = fallback == nil ? swift + "?" : swift

    return ("Usd.\(property.isUniform ? "Uniform" : "")Property<\(value)>", "\(name), .\(type), \(fallback ?? "nil")")
  }

  private func swiftType(_ property: SchemaProperty, of schemaClass: SchemaClass) -> String?
  {
    guard let type = property.valueType else { return nil }

    if property.isArray
    {
      return property.type == "string[]" ? "[String]" : type.array.map { "Vt.\($0)Array" }
    }

    return property.allowedTokens.isEmpty ? type.swift : "\(schemaClass.swiftName).\(Self.valueName(property))"
  }

  /* ----- values. ----- */

  /// the type of an attribute that allows a few tokens, swift keeps the name `Type` for itself.
  private static func valueName(_ property: SchemaProperty) -> String
  {
    let name = SchemaName.upper(property.apiName)

    return name == "Type" ? "TypeName" : name
  }

  /// the members of a token value, two tokens that read the same in swift keep apart with an underscore.
  private static func tokenMembers(_ property: SchemaProperty) -> [(name: String, value: String)]
  {
    var used: Set<String> = []

    return property.allowedTokens.map
    { value in
      let camel = SchemaName.camel(value)

      return (used.insert(camel).inserted ? camel : camel + "_", value)
    }
  }

  private func tokenValue(_ property: SchemaProperty) -> String
  {
    let name = Self.valueName(property)
    let members = Self.tokenMembers(property)

    return """
      /// The values the schema allows for `\(property.name)`.
      struct \(name): Usd.TokenValue
      {
        public let token: Tf.Token

        public init(_ token: Tf.Token)
        {
          self.token = token
        }

    \(members.map { "    public static let \(SchemaName.escaped($0.name)) = Self(\"\($0.value)\")" }.joined(separator: "\n"))

        public static let allCases: [Self] = [\(members.map { ".\($0.name)" }.joined(separator: ", "))]
      }

    """
  }

  private func literal(_ value: UsdaValue, _ property: SchemaProperty, _ type: String) -> String?
  {
    if property.isArray
    {
      guard case let .list(values) = value else { return nil }

      let literals = values.compactMap { scalar($0, property) }

      return literals.count == values.count ? "[\(literals.joined(separator: ", "))]" : nil
    }

    if !property.allowedTokens.isEmpty, let text = value.text
    {
      if let member = Self.tokenMembers(property).first(where: { $0.value == text }) { return ".\(member.name)" }

      return "\(type)(\"\(text)\")"
    }

    return scalar(value, property)
  }

  private func scalar(_ value: UsdaValue, _ property: SchemaProperty) -> String?
  {
    guard let type = property.valueType?.swift else { return nil }

    switch value
    {
      case let .number(text):
        switch type
        {
          case "Bool": return Double(text) == 0 ? "false" : "true"
          case "Float", "Double": return number(text)
          case "Gf.Half", "Gf.TimeCode": return "\(type)(\(number(text)))"
          default: return text
        }
      case let .word(text):
        switch text.lowercased()
        {
          case "true", "false": return text.lowercased()
          case "inf": return ".infinity"
          case "-inf": return "-.infinity"
          default: return nil
        }
      case let .string(text), let .asset(text):
        let quoted = "\"\(text.replacingOccurrences(of: "\\", with: "\\\\").replacingOccurrences(of: "\"", with: "\\\""))\""

        return type == "String" ? quoted : "\(type)(\(quoted))"
      case let .tuple(values):
        let flat = values.flatMap
        { value in
          if case let .tuple(inner) = value { return inner }

          return [value]
        }

        let numbers = flat.compactMap(\.text).map(number)

        return numbers.count == flat.count ? "\(type)(\(numbers.joined(separator: ", ")))" : nil
      default: return nil
    }
  }

  private func number(_ text: String) -> String
  {
    switch text.lowercased()
    {
      case "inf": return ".infinity"
      case "-inf": return "-.infinity"
      case "nan": return ".nan"
      default: break
    }

    var text = text

    if text.hasPrefix(".") { text = "0" + text }
    if text.hasPrefix("-.") { text = "-0" + text.dropFirst() }
    if text.hasSuffix(".") { text += "0" }

    return text
  }

  /* ----- documentation. ----- */

  /// the first paragraph, without its markup, wrapped.
  static func doc(_ text: String, indent: Int) -> String
  {
    var paragraph = ""

    for line in text.components(separatedBy: "\n")
    {
      let line = line.trimmingCharacters(in: .whitespaces)

      if line.isEmpty
      {
        if paragraph.isEmpty { continue }
        break
      }

      paragraph += (paragraph.isEmpty ? "" : " ") + line
    }

    let rules: [(String, String)] = [
      (#"\\(ref|sa|see|link)\s+\S+\s+"([^"]*)""#, "$2"),
      // a see also that points at the c++ api means nothing in swift
      (#"\\(sa|see)\s+[A-Za-z_][A-Za-z0-9_:]*(\(\))?"#, ""),
      (#"\\(em|a|b|p|c|ref|li|sa|see|note|link|endlink|deprecated)\b\s*"#, ""),
      (#"</?[a-zA-Z]+[^>]*>"#, ""),
      (#"\s+"#, " "),
    ]

    for (pattern, replacement) in rules
    {
      paragraph = paragraph.replacingOccurrences(of: pattern, with: replacement, options: .regularExpression)
    }

    let prefix = String(repeating: " ", count: indent) + "/// "
    var lines: [String] = []

    for word in paragraph.split(separator: " ")
    {
      if let last = lines.last, last.count + word.count < 96
      {
        lines[lines.count - 1] = last + " " + word
      }
      else
      {
        lines.append(String(word))
      }
    }

    return lines.map { prefix + $0 + "\n" }.joined()
  }
}
