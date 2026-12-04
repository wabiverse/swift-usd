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

#if canImport(Usd)
  import Gf
  import Sdf
  import Tf
  import Usd
  import Vt
#else
  import OpenUSD
#endif

/* ----- Typed. ----- */

public typealias UsdTyped = Pixar.UsdTyped

public extension Usd
{
  /// The base class for all typed schemas (those that can impart a typeName to a UsdPrim), and
  /// therefore the base class for all concrete, instantiable "IsA" schemas.
  typealias Typed = UsdTyped
}

extension Usd.Typed: Usd.TypedSchema
{
  public static let schemaType = Tf.Token("Typed")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- ModelAPI. ----- */

public typealias UsdModelAPI = Pixar.UsdModelAPI

public extension Usd
{
  /// UsdModelAPI is an API schema that provides an interface to a prim's model qualities, if it does,
  /// in fact, represent the root prim of a model.
  typealias ModelAPI = UsdModelAPI
}

extension Usd.ModelAPI: Usd.APISchema
{
  public static let schemaType = Tf.Token("ModelAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- ColorSpaceAPI. ----- */

public typealias UsdColorSpaceAPI = Pixar.UsdColorSpaceAPI

public extension Usd
{
  /// UsdColorSpaceAPI is an API schema that introduces a `colorSpace` property for authoring scene
  /// referred color space opinions. It also provides a mechanism to determine the applicable color
  /// space within a scope through inheritance. Accordingly, this schema may be applied to any prim to
  /// introduce a color space at any point in a compositional hierarchy.
  typealias ColorSpaceAPI = UsdColorSpaceAPI
}

private enum UsdColorSpaceAPIKeys
{
  static let colorSpace_name = Usd.UniformProperty<Tf.Token?>("colorSpace:name", .token, nil)
}

extension Usd.ColorSpaceAPI: Usd.SingleApplySchema, Usd.Namespaces.HasColorSpace
{
  public static let schemaType = Tf.Token("ColorSpaceAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> Usd.ColorSpaceAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.ColorSpace.Keys where Holder == Usd.ColorSpaceAPI
{
  /// The color space that applies to attributes with unauthored color spaces on this prim and its
  /// descendents.
  var name: Usd.UniformProperty<Tf.Token?>
  {
    UsdColorSpaceAPIKeys.colorSpace_name
  }
}

/* ----- ColorSpaceDefinitionAPI. ----- */

public typealias UsdColorSpaceDefinitionAPI = Pixar.UsdColorSpaceDefinitionAPI

public extension Usd
{
  /// UsdColorSpaceDefinitionAPI is an API schema for defining a custom color space. Custom color
  /// spaces become available for use on prims or for assignment to attributes via the colorSpace:name
  /// property on prims that have applied `UsdColorSpaceAPI`. Since color spaces inherit
  /// hierarchically, a custom color space defined on a prim will be available to all descendants of
  /// that prim, unless overridden by a more local color space definition bearing the same name.
  /// Locally redefining color spaces within the same layer could be confusing, so that practice is
  /// discouraged.
  typealias ColorSpaceDefinitionAPI = UsdColorSpaceDefinitionAPI
}

private enum UsdColorSpaceDefinitionAPIKeys
{
  static let name = Usd.UniformProperty<Tf.Token>("colorSpaceDefinition:__INSTANCE_NAME__:name", .token, Tf.Token("custom"))
  static let redChroma = Usd.Property<Gf.Vec2f>("colorSpaceDefinition:__INSTANCE_NAME__:redChroma", .float2, Gf.Vec2f(1, 0))
  static let greenChroma = Usd.Property<Gf.Vec2f>("colorSpaceDefinition:__INSTANCE_NAME__:greenChroma", .float2, Gf.Vec2f(0, 1))
  static let blueChroma = Usd.Property<Gf.Vec2f>("colorSpaceDefinition:__INSTANCE_NAME__:blueChroma", .float2, Gf.Vec2f(0, 0))
  static let whitePoint = Usd.Property<Gf.Vec2f>("colorSpaceDefinition:__INSTANCE_NAME__:whitePoint", .float2, Gf.Vec2f(0.33333333, 0.33333333))
  static let gamma = Usd.Property<Float>("colorSpaceDefinition:__INSTANCE_NAME__:gamma", .float, 1.0)
  static let linearBias = Usd.Property<Float>("colorSpaceDefinition:__INSTANCE_NAME__:linearBias", .float, 0.0)
}

extension Usd.ColorSpaceDefinitionAPI: Usd.MultipleApplySchema
{
  public static let schemaType = Tf.Token("ColorSpaceDefinitionAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> Usd.ColorSpaceDefinitionAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == Usd.ColorSpaceDefinitionAPI
{
  /// The name of the color space defined on this prim.
  var name: Usd.UniformProperty<Tf.Token>
  {
    UsdColorSpaceDefinitionAPIKeys.name
  }

  /// Red chromaticity coordinates
  var redChroma: Usd.Property<Gf.Vec2f>
  {
    UsdColorSpaceDefinitionAPIKeys.redChroma
  }

  /// Green chromaticity coordinates
  var greenChroma: Usd.Property<Gf.Vec2f>
  {
    UsdColorSpaceDefinitionAPIKeys.greenChroma
  }

  /// Blue chromaticity coordinates
  var blueChroma: Usd.Property<Gf.Vec2f>
  {
    UsdColorSpaceDefinitionAPIKeys.blueChroma
  }

  /// Whitepoint chromaticity coordinates
  var whitePoint: Usd.Property<Gf.Vec2f>
  {
    UsdColorSpaceDefinitionAPIKeys.whitePoint
  }

  /// Gamma value of the log section
  var gamma: Usd.Property<Float>
  {
    UsdColorSpaceDefinitionAPIKeys.gamma
  }

  /// Linear bias of the log section
  var linearBias: Usd.Property<Float>
  {
    UsdColorSpaceDefinitionAPIKeys.linearBias
  }
}

/* ----- CollectionAPI. ----- */

public typealias UsdCollectionAPI = Pixar.UsdCollectionAPI

public extension Usd
{
  /// A general purpose API schema used to describe a collection of prims and properties within a
  /// scene. This API schema can be applied to a prim multiple times with different instance names to
  /// define several collections on a single prim.
  typealias CollectionAPI = UsdCollectionAPI
}

public extension Usd.CollectionAPI
{
  /// The values the schema allows for `collection:__INSTANCE_NAME__:expansionRule`.
  struct ExpansionRule: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let explicitOnly = Self("explicitOnly")
    public static let expandPrims = Self("expandPrims")
    public static let expandPrimsAndProperties = Self("expandPrimsAndProperties")

    public static let allCases: [Self] = [.explicitOnly, .expandPrims, .expandPrimsAndProperties]
  }

  /// The values the schema allows for `collection:__INSTANCE_NAME__:mode`.
  struct Mode: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let automatic = Self("automatic")
    public static let relationship = Self("relationship")
    public static let expression = Self("expression")

    public static let allCases: [Self] = [.automatic, .relationship, .expression]
  }
}

private enum UsdCollectionAPIKeys
{
  static let expansionRule = Usd.UniformProperty<Usd.CollectionAPI.ExpansionRule>("collection:__INSTANCE_NAME__:expansionRule", .token, .expandPrims)
  static let includeRoot = Usd.UniformProperty<Bool?>("collection:__INSTANCE_NAME__:includeRoot", .bool, nil)
  static let includes = Usd.RelationshipKey(name: "collection:__INSTANCE_NAME__:includes")
  static let excludes = Usd.RelationshipKey(name: "collection:__INSTANCE_NAME__:excludes")
  static let membershipExpression = Usd.UniformProperty<Sdf.PathExpression?>("collection:__INSTANCE_NAME__:membershipExpression", .pathExpression, nil)
  static let mode = Usd.UniformProperty<Usd.CollectionAPI.Mode>("collection:__INSTANCE_NAME__:mode", .token, .automatic)
  static let collection = Usd.OpaqueKey("collection:__INSTANCE_NAME__", .opaque)
}

extension Usd.CollectionAPI: Usd.MultipleApplySchema
{
  public static let schemaType = Tf.Token("CollectionAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> Usd.CollectionAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == Usd.CollectionAPI
{
  /// Specifies how the paths that are included in the collection must be expanded to determine its
  /// members.
  var expansionRule: Usd.UniformProperty<Usd.CollectionAPI.ExpansionRule>
  {
    UsdCollectionAPIKeys.expansionRule
  }

  /// Boolean attribute indicating whether the pseudo-root path `</>` should be counted as one of the
  /// included target paths. The fallback is false. This separate attribute is required because
  /// relationships cannot directly target the root.
  var includeRoot: Usd.UniformProperty<Bool?>
  {
    UsdCollectionAPIKeys.includeRoot
  }

  /// Specifies a list of targets that are included in the collection. This can target prims or
  /// properties directly. A collection can insert the rules of another collection by making its
  /// includes relationship target the collection:{collectionName} property on the owning prim of the
  /// collection to be included
  var includes: Usd.RelationshipKey
  {
    UsdCollectionAPIKeys.includes
  }

  /// Specifies a list of targets that are excluded below the included paths in this collection. This
  /// can target prims or properties directly, but cannot target another collection. This is to keep
  /// the membership determining logic simple, efficient and easier to reason about. Finally, it is
  /// invalid for a collection to exclude paths that are not included in it. The presence of such
  /// "orphaned" excluded paths will not affect the set of paths included in the collection, but may
  /// affect the performance of querying membership of a path in the collection (see
  /// UsdCollectionAPI::MembershipQuery::IsPathIncluded) or of enumerating the objects belonging to
  /// the collection (see UsdCollectionAPI::GetIncludedObjects).
  var excludes: Usd.RelationshipKey
  {
    UsdCollectionAPIKeys.excludes
  }

  /// Specifies a path expression that determines membership in this collection.
  var membershipExpression: Usd.UniformProperty<Sdf.PathExpression?>
  {
    UsdCollectionAPIKeys.membershipExpression
  }

  /// Specifies which mode the collection uses to determine membership: `automatic`, `relationship`,
  /// or `expression`. `automatic` - the collection's mode is inferred from its authored properties.
  /// If either or both of the `includes` and `excludes` relationships have valid targets, or the
  /// `includeRoot` attribute is set to `true`, the collection is in *relationship-mode* and the
  /// `membershipExpression` attribute is ignored. Otherwise, the collection is in *expression-mode*
  /// and the `membershipExpression` attribute applies. This is the default behavior and is backward
  /// compatible with collections that predate this attribute. `relationship` - the collection is
  /// explicitly in *relationship-mode*. The `includes`, `excludes`, and `includeRoot` attributes
  /// determine membership, and `membershipExpression` is ignored. `expression` - the collection is
  /// explicitly in *expression-mode*. The `membershipExpression` attribute determines membership, and
  /// `includes`, `excludes`, and `includeRoot` are ignored. The fallback value is `automatic`.
  var mode: Usd.UniformProperty<Usd.CollectionAPI.Mode>
  {
    UsdCollectionAPIKeys.mode
  }

  /// This property represents the collection for the purpose of allowing another collection to
  /// include it. When this property is targeted by another collection's includes relationship, the
  /// rules of this collection will be inserted into the rules of the collection that includes it.
  var collection: Usd.OpaqueKey
  {
    UsdCollectionAPIKeys.collection
  }
}

/* ----- ClipsAPI. ----- */

public typealias UsdClipsAPI = Pixar.UsdClipsAPI

public extension Usd
{
  /// UsdClipsAPI is an API schema that provides an interface to a prim's clip metadata. Clips are a
  /// "value resolution" feature that allows one to specify a sequence of usd files (clips) to be
  /// consulted, over time, as a source of varying overrides for the prims at and beneath this prim in
  /// namespace.
  typealias ClipsAPI = UsdClipsAPI
}

extension Usd.ClipsAPI: Usd.APISchema
{
  public static let schemaType = Tf.Token("ClipsAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}
