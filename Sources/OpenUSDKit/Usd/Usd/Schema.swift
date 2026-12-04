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
  import Sdf
  import Tf
  import Usd
#else
  import OpenUSD
#endif

public extension Usd
{
  /**
   * # Usd.Schema
   *
   * A typed view of a ``Usd/Prim``, every schema OpenUSD ships conforms to it.
   *
   * Properties read the way they are spelled in a file, with a dot for every colon.
   *
   * ```swift
   * let light = UsdLux.SphereLight.define(stage, path: "/Light")
   * light.inputs.radius = 2
   * light.at(24).inputs.intensity = 4
   * light.attributes.inputs.intensity.isValid
   * ``` */
  protocol Schema: PropertyHolder
  {
    /// The name this schema is registered with, like `Sphere` or `PhysicsRigidBodyAPI`.
    static var schemaType: Tf.Token { get }

    /// The schema's name without its version, `Capsule_1` is version 1 of `Capsule`.
    static var schemaFamily: Tf.Token { get }

    /// The schema's version, zero for most.
    static var schemaVersion: UInt32 { get }
  }

  /// A schema that a prim is, rather than one that is applied to it.
  protocol TypedSchema: Schema
  {
    init(_ prim: Usd.Prim)
  }

  /// A type that prims can be defined with.
  protocol ConcreteSchema: TypedSchema
  {}

  /// A schema that adds to a prim of any type.
  protocol APISchema: Schema
  {
    init(_ prim: Usd.Prim)
  }

  /// An api schema that can be applied to a prim once.
  protocol SingleApplySchema: APISchema
  {
    /// Applies this schema to a prim.
    @discardableResult
    static func apply(_ prim: Usd.Prim) -> Self
  }

  /// An api schema that can be applied to a prim many times, under a different name each time.
  protocol MultipleApplySchema: Schema
  {
    init(_ prim: Usd.Prim, _ instance: Tf.Token)

    /// The name this schema is applied under.
    var instanceName: Tf.Token { get }

    /// Applies this schema to a prim under a name.
    @discardableResult
    static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> Self
  }
}

public extension Usd.Schema
{
  static var schemaFamily: Tf.Token
  {
    schemaType
  }

  static var schemaVersion: UInt32
  {
    0
  }

  /// The path of the prim this schema looks at.
  var path: Sdf.Path
  {
    prim.path
  }

  /// Applies an api schema to the prim this schema looks at.
  @discardableResult
  func apply<S: Usd.SingleApplySchema>(_: S.Type) -> S
  {
    S.apply(prim)
  }

  /// Applies an api schema to the prim this schema looks at, under a name.
  @discardableResult
  func apply<S: Usd.MultipleApplySchema>(_: S.Type, _ instance: String) -> S
  {
    S.apply(prim, Tf.Token(instance))
  }
}

public extension Usd.ConcreteSchema
{
  /// Defines a prim of this type on a stage, along with any parents it is missing.
  @discardableResult
  static func define(_ stage: UsdStage, path: Sdf.Path) -> Self
  {
    Self(stage.definePrim(path, type: schemaType))
  }

  /// Defines a prim of this type on a stage, along with any parents it is missing.
  @discardableResult
  static func define(_ stage: UsdStage, path: String) -> Self
  {
    define(stage, path: Sdf.Path(path))
  }
}

public extension Usd.TypedSchema
{
  /// The prim at a path seen as this type, check ``isValid`` before using it.
  static func get(_ stage: UsdStage, path: Sdf.Path) -> Self
  {
    Self(stage.getPrim(at: path))
  }

  /// The prim at a path seen as this type, check ``isValid`` before using it.
  static func get(_ stage: UsdStage, path: String) -> Self
  {
    get(stage, path: Sdf.Path(path))
  }

  /// Whether the prim exists and is of this type.
  var isValid: Bool
  {
    prim.is(Self.self)
  }
}

public extension Usd.APISchema
{
  /// The prim at a path seen through this schema, check ``isValid`` before using it.
  static func get(_ stage: UsdStage, path: Sdf.Path) -> Self
  {
    Self(stage.getPrim(at: path))
  }

  /// The prim at a path seen through this schema, check ``isValid`` before using it.
  static func get(_ stage: UsdStage, path: String) -> Self
  {
    get(stage, path: Sdf.Path(path))
  }

  /// Whether the prim exists, and has this schema when it is one that has to be applied.
  var isValid: Bool
  {
    prim.isValid
  }
}

public extension Usd.SingleApplySchema
{
  /// Applies this schema to the prim another schema looks at.
  @discardableResult
  static func apply(_ schema: some Usd.Schema) -> Self
  {
    apply(schema.prim)
  }

  var isValid: Bool
  {
    prim.has(Self.self)
  }
}

public extension Usd.MultipleApplySchema
{
  var propertyInstance: Tf.Token?
  {
    instanceName
  }

  /// Applies this schema to the prim another schema looks at, under a name.
  @discardableResult
  static func apply(_ schema: some Usd.Schema, _ instance: Tf.Token) -> Self
  {
    apply(schema.prim, instance)
  }

  /// Applies this schema to a prim under a name.
  @discardableResult
  static func apply(_ prim: Usd.Prim, _ instance: String) -> Self
  {
    apply(prim, Tf.Token(instance))
  }

  /// Applies this schema to the prim another schema looks at, under a name.
  @discardableResult
  static func apply(_ schema: some Usd.Schema, _ instance: String) -> Self
  {
    apply(schema.prim, Tf.Token(instance))
  }

  /// Whether the prim exists and has this schema under this name.
  var isValid: Bool
  {
    prim.has(Self.self, instanceName)
  }
}

public extension Usd.Prim
{
  /// Whether the prim is of a type, or of one that inherits it.
  func `is`<S: Usd.TypedSchema>(_: S.Type) -> Bool
  {
    isValid && IsA(S.schemaFamily, S.schemaVersion)
  }

  /// The prim seen as a type, or nil when it is not one.
  func `as`<S: Usd.TypedSchema>(_: S.Type) -> S?
  {
    self.is(S.self) ? S(self) : nil
  }

  /// Applies an api schema to the prim.
  @discardableResult
  func apply<S: Usd.SingleApplySchema>(_: S.Type) -> S
  {
    S.apply(self)
  }

  /// Applies an api schema to the prim, under a name.
  @discardableResult
  func apply<S: Usd.MultipleApplySchema>(_: S.Type, _ instance: String) -> S
  {
    S.apply(self, Tf.Token(instance))
  }

  /// Whether an api schema is applied to the prim.
  func has<S: Usd.SingleApplySchema>(_: S.Type) -> Bool
  {
    isValid && HasAPI(S.schemaFamily, S.schemaVersion)
  }

  /// Whether an api schema is applied to the prim under a name.
  func has<S: Usd.MultipleApplySchema>(_: S.Type, _ instance: Tf.Token) -> Bool
  {
    isValid && HasAPI(S.schemaFamily, S.schemaVersion, instance)
  }

  /// The prim seen through an api schema, or nil when it is not applied.
  func `as`<S: Usd.SingleApplySchema>(_: S.Type) -> S?
  {
    has(S.self) ? S(self) : nil
  }

  /// The prim seen through an api schema applied under a name, or nil when it is not applied.
  func `as`<S: Usd.MultipleApplySchema>(_: S.Type, _ instance: Tf.Token) -> S?
  {
    has(S.self, instance) ? S(self, instance) : nil
  }
}
