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

#if canImport(UsdLod)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdLod
  import Vt
#else
  import OpenUSD
#endif

/* ----- LODRootAPI. ----- */

public typealias UsdLodRootAPI = Pixar.UsdLodRootAPI

public extension UsdLod
{
  /// API for configuring Level of Detail (LOD) facilities on a prim.
  typealias RootAPI = UsdLodRootAPI
}

private enum UsdLodRootAPIKeys
{
  static let lod_default_index = Usd.Property<Int32>("lod:default:index", .int, 0)
  static let lod_heuristics = Usd.RelationshipKey(name: "lod:heuristics")
}

extension UsdLod.RootAPI: Usd.SingleApplySchema, Usd.Namespaces.HasLodDefault
{
  public static let schemaType = Tf.Token("LODRootAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLod.RootAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Lod.Keys where Holder == UsdLod.RootAPI
{
  /// Relationship targeting all the heuristic prims that could be used for this particular LOD root.
  /// The choice of which heuristic(s) will be used is up to the renderer.
  var heuristics: Usd.RelationshipKey
  {
    UsdLodRootAPIKeys.lod_heuristics
  }
}

public extension Usd.Properties.Lod.Default.Keys where Holder == UsdLod.RootAPI
{
  /// The LOD item child to use if none of the heuristics are understood by the renderer or if none
  /// return a usable LOD.
  var index: Usd.Property<Int32>
  {
    UsdLodRootAPIKeys.lod_default_index
  }
}

/* ----- LODOverrideAPI. ----- */

public typealias UsdLodOverrideAPI = Pixar.UsdLodOverrideAPI

public extension UsdLod
{
  /// API for overriding Level of Detail (LOD) choices.
  typealias OverrideAPI = UsdLodOverrideAPI
}

public extension UsdLod.OverrideAPI
{
  /// The values the schema allows for `lod:override:mode`.
  struct LodOverrideMode: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let inherited = Self("inherited")
    public static let noOverride = Self("noOverride")
    public static let indexedLOD = Self("indexedLOD")
    public static let noLOD = Self("noLOD")
    public static let allLOD = Self("allLOD")

    public static let allCases: [Self] = [.inherited, .noOverride, .indexedLOD, .noLOD, .allLOD]
  }
}

private enum UsdLodOverrideAPIKeys
{
  static let lod_override_mode = Usd.Property<UsdLod.OverrideAPI.LodOverrideMode>("lod:override:mode", .token, .inherited)
  static let lod_override_index = Usd.Property<Float>("lod:override:index", .float, 0)
}

extension UsdLod.OverrideAPI: Usd.SingleApplySchema, Usd.Namespaces.HasLodOverride
{
  public static let schemaType = Tf.Token("LODOverrideAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLod.OverrideAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Lod.Override.Keys where Holder == UsdLod.OverrideAPI
{
  /// How to apply override to LOD decisions. Valid values are:
  var mode: Usd.Property<UsdLod.OverrideAPI.LodOverrideMode>
  {
    UsdLodOverrideAPIKeys.lod_override_mode
  }

  /// The index value to use when lod:override:mode is "indexedLOD".
  var index: Usd.Property<Float>
  {
    UsdLodOverrideAPIKeys.lod_override_index
  }
}

/* ----- LODHeuristic. ----- */

public typealias UsdLodHeuristic = Pixar.UsdLodHeuristic

public extension UsdLod
{
  /// Base class for LOD Heuristics.
  typealias Heuristic = UsdLodHeuristic

  /// What ``Heuristic`` shares with the schemas that build on it.
  protocol HeuristicSchema: Usd.TypedSchema, Usd.Namespaces.HasLod
  {}
}

private enum UsdLodHeuristicKeys
{
  static let lod_domain = Usd.UniformProperty<Tf.Token?>("lod:domain", .token, nil)
}

extension UsdLod.Heuristic: UsdLod.HeuristicSchema
{
  public static let schemaType = Tf.Token("LODHeuristic")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Lod.Keys where Holder: UsdLod.HeuristicSchema
{
  /// The "domain" of this heuristic. Predefined generic domains include "imaging", "physics", and
  /// "audio". Other generic domain names may be added in the future. If you are creating your own
  /// unique heuristics, it is recommended that you prefix them with your company, product, or
  /// renderer name.
  var domain: Usd.UniformProperty<Tf.Token?>
  {
    UsdLodHeuristicKeys.lod_domain
  }
}

/* ----- LODDistanceHeuristic. ----- */

public typealias UsdLodDistanceHeuristic = Pixar.UsdLodDistanceHeuristic

public extension UsdLod
{
  /// This LOD heuristic selects LOD children on the basis of distance from the view point to the LOD
  /// root.
  typealias DistanceHeuristic = UsdLodDistanceHeuristic
}

private enum UsdLodDistanceHeuristicKeys
{
  static let center = Usd.Property<Gf.Vec3f>("center", .point3f, Gf.Vec3f(0.0, 0.0, 0.0))
  static let boundingVolume = Usd.RelationshipKey(name: "boundingVolume")
  static let thresholds = Usd.UniformProperty<Vt.FloatArray>("thresholds", .floatArray, [])
  static let blendThresholds = Usd.UniformProperty<Vt.FloatArray>("blendThresholds", .floatArray, [])
}

extension UsdLod.DistanceHeuristic: UsdLod.HeuristicSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("LODDistanceHeuristic")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLod.DistanceHeuristic
{
  /// The center point of this LOD Root in local coordinates.
  var center: Usd.Property<Gf.Vec3f>
  {
    UsdLodDistanceHeuristicKeys.center
  }

  /// Optional relationship to a Boundable prim that defines the bounding volume for this LOD Root,
  /// the prim's extent will be used for distance calculation if it is valid (not empty). The distance
  /// will be calculated from the viewpoint to the nearest point on the extent box.
  var boundingVolume: Usd.RelationshipKey
  {
    UsdLodDistanceHeuristicKeys.boundingVolume
  }

  /// This defines the distance thresholds for LOD transitions in ascending order.
  var thresholds: Usd.UniformProperty<Vt.FloatArray>
  {
    UsdLodDistanceHeuristicKeys.thresholds
  }

  /// This defines distance thresholds for LOD transitions in ascending order. If the blend threshold
  /// values are defined, then the calculation can return a result between two levels of detail that
  /// can be used to blend or combine multiple LOD items.
  var blendThresholds: Usd.UniformProperty<Vt.FloatArray>
  {
    UsdLodDistanceHeuristicKeys.blendThresholds
  }
}

/* ----- LODScreenSizeHeuristic. ----- */

public typealias UsdLodScreenSizeHeuristic = Pixar.UsdLodScreenSizeHeuristic

public extension UsdLod
{
  /// This LOD heuristic selects LOD children on the basis of the fraction of the viewplane would be
  /// covered by the extent.
  typealias ScreenSizeHeuristic = UsdLodScreenSizeHeuristic
}

public extension UsdLod.ScreenSizeHeuristic
{
  /// The values the schema allows for `projectionMethod`.
  struct ProjectionMethod: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let projectedExtent = Self("projectedExtent")
    public static let projectedSphere = Self("projectedSphere")

    public static let allCases: [Self] = [.projectedExtent, .projectedSphere]
  }
}

private enum UsdLodScreenSizeHeuristicKeys
{
  static let extent = Usd.Property<Vt.Vec3fArray>("extent", .float3Array, [Gf.Vec3f(-1.0, -1.0, -1.0), Gf.Vec3f(1.0, 1.0, 1.0)])
  static let boundingVolume = Usd.RelationshipKey(name: "boundingVolume")
  static let projectionMethod = Usd.UniformProperty<UsdLod.ScreenSizeHeuristic.ProjectionMethod>("projectionMethod", .token, .projectedSphere)
  static let thresholds = Usd.UniformProperty<Vt.FloatArray>("thresholds", .floatArray, [])
  static let blendThresholds = Usd.UniformProperty<Vt.FloatArray>("blendThresholds", .floatArray, [])
}

extension UsdLod.ScreenSizeHeuristic: UsdLod.HeuristicSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("LODScreenSizeHeuristic")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLod.ScreenSizeHeuristic
{
  /// The extent of this LOD Root in local coordinates.
  var extent: Usd.Property<Vt.Vec3fArray>
  {
    UsdLodScreenSizeHeuristicKeys.extent
  }

  /// Optional relationship to a Boundable prim that defines the bounding volume for this LOD Root,
  /// used for size calculation if the referenced prim has a valid extent.
  var boundingVolume: Usd.RelationshipKey
  {
    UsdLodScreenSizeHeuristicKeys.boundingVolume
  }

  /// Defines how screen size is calculated.
  var projectionMethod: Usd.UniformProperty<UsdLod.ScreenSizeHeuristic.ProjectionMethod>
  {
    UsdLodScreenSizeHeuristicKeys.projectionMethod
  }

  /// The screen size thresholds for LOD transitions in descending order as a fraction of the viewport
  /// size.
  var thresholds: Usd.UniformProperty<Vt.FloatArray>
  {
    UsdLodScreenSizeHeuristicKeys.thresholds
  }

  /// This defines screen size thresholds for LOD transitions in descending order. The blend threshold
  /// is consulted for transitions that blend or combine multiple LOD items.
  var blendThresholds: Usd.UniformProperty<Vt.FloatArray>
  {
    UsdLodScreenSizeHeuristicKeys.blendThresholds
  }
}
