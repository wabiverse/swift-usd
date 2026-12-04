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

extension SchemaWriter
{
  /// a test for every schema, openusd itself says which properties each one has and what they fall back to.
  func tests() -> String
  {
    let classes = model.classes.filter { $0.kind != .abstract && $0.kind != .nonApplied }

    var text = Self.header + """

    import XCTest
    @testable import OpenUSDKit

    final class SchemaTests: XCTestCase
    {

    """

    text += classes.map
    { schemaClass in
      var lines: [String] = []
      var seen: Set<String> = []
      var overridden: Set<String> = []

      func line(_ name: String, _ names: String, _ value: String)
      {
        lines.append("      $1.add(\(names), \(value)\(overridden.contains(name) ? ", overridden: true" : ""))")
      }

      func visit(_ base: SchemaClass)
      {
        // only openusd knows these fallbacks, the ones swift has are from where the property was declared first
        let inherited = model.inherited(by: base)
        overridden.formUnion(base.overrides)
        overridden.formUnion(base.properties.filter { property in inherited[property.name]?.contains { $0.property.type == property.type } == true }.map(\.name))

        for property in base.properties where seen.insert(property.name).inserted
        {
          let path = property.path.map(SchemaName.escaped).joined(separator: ".")
          let value = property.type == "opaque" ? "nil" : "$0.\(path)"
          line(property.name, "$0.names.\(path)", value)
        }

        for builtin in base.builtins where builtin.instance != nil
        {
          guard let instance = builtin.instance, let applied = model.byName[builtin.schema] else { continue }

          for property in applied.properties
          {
            let name = property.name.replacingOccurrences(of: "__INSTANCE_NAME__", with: instance)

            guard seen.insert(name).inserted else { continue }

            let holder = "$0." + (applied.prefix.split(separator: ":").map(String.init) + [instance]).joined(separator: ".")
            let path = property.path.map(SchemaName.escaped).joined(separator: ".")
            line(name, "\(holder).names.\(path)", property.type == "opaque" ? "nil" : "\(holder).\(path)")
          }
        }

        model.bases(of: base).forEach(visit)
      }

      visit(schemaClass)

      return """
        func test\(schemaClass.cxxName)()
        {
          SchemaCheck.run(\(schemaClass.swiftName).self)
          {
      \(lines.isEmpty ? "      _ = ($0, $1)" : lines.joined(separator: "\n"))
          }
        }

      """
    }
    .joined(separator: "\n")

    return text + "}\n"
  }
}
