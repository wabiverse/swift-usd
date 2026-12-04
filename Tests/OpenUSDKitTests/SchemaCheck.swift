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

import XCTest
@testable import OpenUSDKit

/// the plugins openusd finds its schemas through, found once for every test.
enum TestPlugins
{
  static let ready: Void = Pixar.Bundler.shared.setup(.resources)
}

/// compares the swift side of a schema with what openusd has registered for it.
final class SchemaCheck
{
  private(set) var properties: [(name: String, value: String, overridden: Bool)] = []

  func add(_ name: Tf.Token, _ value: Any?, overridden: Bool = false)
  {
    properties.append((name.string, value.map { "\($0)" } ?? "nil", overridden))
  }

  /// the properties of a prim that has the schema, and of one that has nothing and shows what swift falls back to.
  private static func compare<S: Usd.Schema>(_ schema: S, _ plain: S, _ list: (S, SchemaCheck) -> Void)
  {
    let registered = SchemaCheck()
    list(schema, registered)

    let fallback = SchemaCheck()
    list(plain, fallback)

    let expected = Set(schema.prim.attributes.map(\.name.string) + schema.prim.relationships.map(\.name.string))

    XCTAssertEqual(Set(registered.properties.map(\.name)), expected, "\(S.schemaType.string)")

    for (one, other) in zip(registered.properties, fallback.properties) where !one.overridden
    {
      XCTAssertEqual(one.value, other.value, "\(S.schemaType.string) \(one.name)")
    }
  }

  static func run<S: Usd.ConcreteSchema>(_: S.Type, _ list: (S, SchemaCheck) -> Void)
  {
    _ = TestPlugins.ready
    let stage = Usd.Stage.createInMemory()

    compare(S.define(stage, path: "/A"), S(stage.definePrim("/B")), list)
  }

  static func run<S: Usd.SingleApplySchema>(_: S.Type, _ list: (S, SchemaCheck) -> Void)
  {
    _ = TestPlugins.ready
    let stage = Usd.Stage.createInMemory()

    compare(S.apply(stage.definePrim("/A")), S(stage.definePrim("/B")), list)
  }

  static func run<S: Usd.MultipleApplySchema>(_: S.Type, _ list: (S, SchemaCheck) -> Void)
  {
    _ = TestPlugins.ready
    let stage = Usd.Stage.createInMemory()

    compare(S.apply(stage.definePrim("/A"), "x"), S(stage.definePrim("/B"), Tf.Token("x")), list)
  }
}
