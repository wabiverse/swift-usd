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

#if canImport(Usd)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdGeom
#else
  import OpenUSD
#endif

public extension Usd
{
  /// Something that can be written inside a stage, or inside another prim.
  protocol PrimContent
  {
    /// Authors the content below a prim.
    func author(on stage: UsdStage, in parent: Sdf.Path)
  }

  /**
   * # Usd.Definition
   *
   * A prim that has been described, and is authored once the stage it is in gets to it.
   *
   * ```swift
   * let stage = Usd.Stage.createNew("HelloWorld.usda")
   * {
   *   UsdGeom.Xform.define("Hello")
   *   {
   *     UsdGeom.Sphere.define("World")
   *       .set(\.radius, to: 2)
   *       .translate(0, 1, 0)
   *
   *     UsdLux.SphereLight.define("Light")
   *       .set(\.inputs.intensity, to: 500)
   *       .apply(UsdLux.ShapingAPI.self) { $0.inputs.shaping.focus = 2 }
   *   }
   * }
   * ``` */
  struct Definition<Holder: Usd.PropertyHolder>: PrimContent
  {
    /// Where the prim is made. The closure takes this one Swift struct instead of the stage and the path, because
    /// a closure over C++ types stored in a generic type crashes the debug info of Swift 6.3 and later on Windows
    /// and Android.
    struct Site
    {
      let stage: UsdStage
      let path: Sdf.Path
    }

    let name: String
    let make: (Site) -> Holder
    var edits: [(Holder) -> Void] = []
    let content: [any Usd.PrimContent]

    public func author(on stage: UsdStage, in parent: Sdf.Path)
    {
      let path = parent.AppendPath(Sdf.Path(name))
      let holder = make(Site(stage: stage, path: path))

      edits.forEach { $0(holder) }
      content.forEach { $0.author(on: stage, in: path) }
    }
  }

  /// Gathers prims that are written one after another.
  @resultBuilder
  enum PrimBuilder
  {
    public static func buildExpression(_ content: some Usd.PrimContent) -> [any Usd.PrimContent]
    {
      [content]
    }

    public static func buildExpression(_ content: [any Usd.PrimContent]) -> [any Usd.PrimContent]
    {
      content
    }

    public static func buildBlock(_ parts: [any Usd.PrimContent]...) -> [any Usd.PrimContent]
    {
      parts.flatMap(\.self)
    }

    public static func buildOptional(_ part: [any Usd.PrimContent]?) -> [any Usd.PrimContent]
    {
      part ?? []
    }

    public static func buildEither(first part: [any Usd.PrimContent]) -> [any Usd.PrimContent]
    {
      part
    }

    public static func buildEither(second part: [any Usd.PrimContent]) -> [any Usd.PrimContent]
    {
      part
    }

    public static func buildArray(_ parts: [[any Usd.PrimContent]]) -> [any Usd.PrimContent]
    {
      parts.flatMap(\.self)
    }

    public static func buildLimitedAvailability(_ part: [any Usd.PrimContent]) -> [any Usd.PrimContent]
    {
      part
    }
  }
}

public extension Usd.Definition
{
  /// Runs on the prim once it is there, for anything the other modifiers don't cover.
  func with(_ edit: @escaping (Holder) -> Void) -> Self
  {
    var copy = self
    copy.edits.append(edit)

    return copy
  }

  /// Sets a property, spelled the way it is on the prim itself, like `\.inputs.shaping.focus`.
  func set<V>(_ property: ReferenceWritableKeyPath<Holder, V>, to value: V) -> Self
  {
    with { $0[keyPath: property] = value }
  }

  /// Sets a property at a time.
  func set<V>(_ property: ReferenceWritableKeyPath<Usd.ValuesAtTime<Usd.Properties<Holder>>, V>, to value: V, at time: Double) -> Self
  {
    with { $0.at(time)[keyPath: property] = value }
  }

  /// Applies an api schema, and sets it up.
  func apply<S: Usd.SingleApplySchema>(_: S.Type, _ edit: @escaping (S) -> Void = { _ in }) -> Self
  {
    with { edit($0.prim.apply(S.self)) }
  }

  /// Applies an api schema under a name, and sets it up.
  func apply<S: Usd.MultipleApplySchema>(_: S.Type, _ instance: String, _ edit: @escaping (S) -> Void = { _ in }) -> Self
  {
    with { edit($0.prim.apply(S.self, instance)) }
  }

  /// Writes the prim's documentation.
  func set(doc: String) -> Self
  {
    with { $0.prim.set(doc: doc) }
  }
}

public extension Usd.Definition where Holder: UsdGeom.XformableSchema
{
  /// Moves the prim.
  func translate(_ x: Double, _ y: Double, _ z: Double) -> Self
  {
    with { _ = UsdGeom.XformCommonAPI($0.prim).SetTranslate(Gf.Vec3d(x, y, z), .Default()) }
  }

  private static var xyz: UsdGeom.XformCommonAPI.RotationOrder
  {
    UsdGeom.XformCommonAPI.RotationOrder(rawValue: 0)
  }

  /// Turns the prim around x, then y, then z, in degrees.
  func rotate(_ x: Float, _ y: Float, _ z: Float) -> Self
  {
    with { _ = UsdGeom.XformCommonAPI($0.prim).SetRotate(Gf.Vec3f(x, y, z), Self.xyz, .Default()) }
  }

  /// Scales the prim.
  func scale(_ x: Float, _ y: Float, _ z: Float) -> Self
  {
    with { _ = UsdGeom.XformCommonAPI($0.prim).SetScale(Gf.Vec3f(x, y, z), .Default()) }
  }

  /// Scales the prim by the same amount along every axis.
  func scale(_ amount: Float) -> Self
  {
    scale(amount, amount, amount)
  }
}

public extension Usd.ConcreteSchema
{
  /// Describes a prim of this type, for a stage or a prim to define.
  static func define(_ name: String, @Usd.PrimBuilder _ content: () -> [any Usd.PrimContent] = { [] }) -> Usd.Definition<Self>
  {
    Usd.Definition(name: name, make: { define($0.stage, path: $0.path) }, content: content())
  }
}

public extension Usd.Prim
{
  /// Describes a prim of any type, or of none.
  static func define(_ name: String,
                     type: Tf.Token = Tf.Token(),
                     @Usd.PrimBuilder _ content: () -> [any Usd.PrimContent] = { [] }) -> Usd.Definition<Usd.Prim>
  {
    Usd.Definition(name: name, make: { $0.stage.definePrim($0.path, type: type) }, content: content())
  }
}

public extension Usd.PropertyHolder
{
  /// Defines prims below this one.
  @discardableResult
  func define(@Usd.PrimBuilder _ content: () -> [any Usd.PrimContent]) -> Self
  {
    let stage = Overlay.Dereference(prim.GetStage())
    content().forEach { $0.author(on: stage, in: prim.path) }

    return self
  }
}

public extension Usd.Stage
{
  /// Defines prims at the root of the stage.
  @discardableResult
  func define(@Usd.PrimBuilder _ content: () -> [any Usd.PrimContent]) -> UsdStage
  {
    content().forEach { $0.author(on: self, in: Sdf.Path.absoluteRootPath()) }

    return self
  }

  /// Writes the stage's documentation.
  @discardableResult
  func set(doc: String) -> UsdStage
  {
    getPseudoRoot().set(doc: doc)

    return self
  }

  /// Creates a stage in a file, call ``save()`` to write what is in it.
  @discardableResult
  static func createNew(_ identifier: String, @Usd.PrimBuilder _ content: () -> [any Usd.PrimContent]) -> UsdStage
  {
    createNew(identifier).define(content)
  }

  /// Creates a stage in memory.
  static func createInMemory(@Usd.PrimBuilder _ content: () -> [any Usd.PrimContent]) -> UsdStage
  {
    createInMemory().define(content)
  }
}
