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

#if canImport(UsdGeom)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdGeom
  import Vt
#else
  import OpenUSD
#endif

/* ----- Imageable. ----- */

public typealias UsdGeomImageable = Pixar.UsdGeomImageable

public extension UsdGeom
{
  /// Base class for all prims that may require rendering or visualization of some sort. The primary
  /// attributes of Imageable are visibility and purpose, which each provide instructions for what
  /// geometry should be included for processing by rendering and other computations.
  typealias Imageable = UsdGeomImageable

  /// What ``Imageable`` shares with the schemas that build on it.
  protocol ImageableSchema: Usd.TypedSchema, Usd.Namespaces.HasPrimvars
  {}
}

public extension UsdGeom.Imageable
{
  /// The values the schema allows for `visibility`.
  struct Visibility: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let inherited = Self("inherited")
    public static let invisible = Self("invisible")

    public static let allCases: [Self] = [.inherited, .invisible]
  }

  /// The values the schema allows for `purpose`.
  struct Purpose: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let `default` = Self("default")
    public static let render = Self("render")
    public static let proxy = Self("proxy")
    public static let guide = Self("guide")

    public static let allCases: [Self] = [.default, .render, .proxy, .guide]
  }
}

private enum UsdGeomImageableKeys
{
  static let visibility = Usd.Property<UsdGeom.Imageable.Visibility>("visibility", .token, .inherited)
  static let purpose = Usd.UniformProperty<UsdGeom.Imageable.Purpose>("purpose", .token, .default)
  static let proxyPrim = Usd.RelationshipKey(name: "proxyPrim")
}

extension UsdGeom.Imageable: UsdGeom.ImageableSchema
{
  public static let schemaType = Tf.Token("Imageable")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdGeom.ImageableSchema
{
  /// Visibility is meant to be the simplest form of "pruning" visibility that is supported by most
  /// DCC apps. Visibility is animatable, allowing a sub-tree of geometry to be present for some
  /// segment of a shot, and absent from others; unlike the action of deactivating geometry prims,
  /// invisible geometry is still available for inspection, for positioning, for defining volumes,
  /// etc.
  var visibility: Usd.Property<UsdGeom.Imageable.Visibility>
  {
    UsdGeomImageableKeys.visibility
  }

  /// Purpose is a classification of geometry into categories that can each be independently included
  /// or excluded from traversals of prims on a stage, such as rendering or bounding-box computation
  /// traversals.
  var purpose: Usd.UniformProperty<UsdGeom.Imageable.Purpose>
  {
    UsdGeomImageableKeys.purpose
  }

  /// The proxyPrim relationship allows us to link a prim whose purpose is "render" to its (single
  /// target) purpose="proxy" prim. This is entirely optional, but can be useful in several scenarios:
  var proxyPrim: Usd.RelationshipKey
  {
    UsdGeomImageableKeys.proxyPrim
  }
}

/* ----- VisibilityAPI. ----- */

public typealias UsdGeomVisibilityAPI = Pixar.UsdGeomVisibilityAPI

public extension UsdGeom
{
  /// UsdGeomVisibilityAPI introduces properties that can be used to author visibility opinions.
  typealias VisibilityAPI = UsdGeomVisibilityAPI
}

public extension UsdGeom.VisibilityAPI
{
  /// The values the schema allows for `guideVisibility`.
  struct GuideVisibility: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let inherited = Self("inherited")
    public static let invisible = Self("invisible")
    public static let visible = Self("visible")

    public static let allCases: [Self] = [.inherited, .invisible, .visible]
  }

  /// The values the schema allows for `proxyVisibility`.
  struct ProxyVisibility: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let inherited = Self("inherited")
    public static let invisible = Self("invisible")
    public static let visible = Self("visible")

    public static let allCases: [Self] = [.inherited, .invisible, .visible]
  }

  /// The values the schema allows for `renderVisibility`.
  struct RenderVisibility: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let inherited = Self("inherited")
    public static let invisible = Self("invisible")
    public static let visible = Self("visible")

    public static let allCases: [Self] = [.inherited, .invisible, .visible]
  }
}

private enum UsdGeomVisibilityAPIKeys
{
  static let guideVisibility = Usd.UniformProperty<UsdGeom.VisibilityAPI.GuideVisibility>("guideVisibility", .token, .invisible)
  static let proxyVisibility = Usd.UniformProperty<UsdGeom.VisibilityAPI.ProxyVisibility>("proxyVisibility", .token, .inherited)
  static let renderVisibility = Usd.UniformProperty<UsdGeom.VisibilityAPI.RenderVisibility>("renderVisibility", .token, .inherited)
}

extension UsdGeom.VisibilityAPI: Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("VisibilityAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdGeom.VisibilityAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.VisibilityAPI
{
  /// This attribute controls visibility for geometry with purpose "guide".
  var guideVisibility: Usd.UniformProperty<UsdGeom.VisibilityAPI.GuideVisibility>
  {
    UsdGeomVisibilityAPIKeys.guideVisibility
  }

  /// This attribute controls visibility for geometry with purpose "proxy".
  var proxyVisibility: Usd.UniformProperty<UsdGeom.VisibilityAPI.ProxyVisibility>
  {
    UsdGeomVisibilityAPIKeys.proxyVisibility
  }

  /// This attribute controls visibility for geometry with purpose "render".
  var renderVisibility: Usd.UniformProperty<UsdGeom.VisibilityAPI.RenderVisibility>
  {
    UsdGeomVisibilityAPIKeys.renderVisibility
  }
}

/* ----- PrimvarsAPI. ----- */

public typealias UsdGeomPrimvarsAPI = Pixar.UsdGeomPrimvarsAPI

public extension UsdGeom
{
  /// UsdGeomPrimvarsAPI encodes geometric "primitive variables", as UsdGeomPrimvar, which interpolate
  /// across a primitive's topology, can override shader inputs, and inherit down namespace.
  typealias PrimvarsAPI = UsdGeomPrimvarsAPI
}

extension UsdGeom.PrimvarsAPI: Usd.APISchema
{
  public static let schemaType = Tf.Token("PrimvarsAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- Xformable. ----- */

public typealias UsdGeomXformable = Pixar.UsdGeomXformable

public extension UsdGeom
{
  /// Base class for all transformable prims, which allows arbitrary sequences of component affine
  /// transformations to be encoded.
  typealias Xformable = UsdGeomXformable

  /// What ``Xformable`` shares with the schemas that build on it.
  protocol XformableSchema: UsdGeom.ImageableSchema
  {}
}

private enum UsdGeomXformableKeys
{
  static let xformOpOrder = Usd.UniformProperty<Vt.TokenArray?>("xformOpOrder", .tokenArray, nil)
}

extension UsdGeom.Xformable: UsdGeom.XformableSchema
{
  public static let schemaType = Tf.Token("Xformable")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdGeom.XformableSchema
{
  /// Encodes the sequence of transformation operations in the order in which they should be pushed
  /// onto a transform stack while visiting a UsdStage's prims in a graph traversal that will effect
  /// the desired positioning for this prim and its descendant prims.
  var xformOpOrder: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdGeomXformableKeys.xformOpOrder
  }
}

/* ----- Scope. ----- */

public typealias UsdGeomScope = Pixar.UsdGeomScope

public extension UsdGeom
{
  /// Scope is the simplest grouping primitive, and does not carry the baggage of transformability.
  /// Note that transforms should inherit down through a Scope successfully - it is just a guaranteed
  /// no-op from a transformability perspective.
  typealias Scope = UsdGeomScope
}

extension UsdGeom.Scope: UsdGeom.ImageableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Scope")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- Xform. ----- */

public typealias UsdGeomXform = Pixar.UsdGeomXform

public extension UsdGeom
{
  /// Concrete prim schema for a transform, which implements Xformable
  typealias Xform = UsdGeomXform
}

extension UsdGeom.Xform: UsdGeom.XformableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Xform")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- Boundable. ----- */

public typealias UsdGeomBoundable = Pixar.UsdGeomBoundable

public extension UsdGeom
{
  /// Boundable introduces the ability for a prim to persistently cache a rectilinear, local-space,
  /// extent.
  typealias Boundable = UsdGeomBoundable

  /// What ``Boundable`` shares with the schemas that build on it.
  protocol BoundableSchema: UsdGeom.XformableSchema
  {}
}

private enum UsdGeomBoundableKeys
{
  static let extent = Usd.Property<Vt.Vec3fArray?>("extent", .float3Array, nil)
}

extension UsdGeom.Boundable: UsdGeom.BoundableSchema
{
  public static let schemaType = Tf.Token("Boundable")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdGeom.BoundableSchema
{
  /// Extent is a three dimensional range measuring the geometric extent of the authored gprim in its
  /// own local space (i.e. its own transform not applied), without accounting for any shader-induced
  /// displacement. If __any__ extent value has been authored for a given Boundable, then it should be
  /// authored at every timeSample at which geometry-affecting properties are authored, to ensure
  /// correct evaluation via ComputeExtent(). If __no__ extent value has been authored, then
  /// ComputeExtent() will call the Boundable's registered ComputeExtentFunction(), which may be
  /// expensive, which is why we strongly encourage proper authoring of extent. ComputeExtent()
  /// UsdGeom_Boundable_Extent.
  var extent: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomBoundableKeys.extent
  }
}

/* ----- Gprim. ----- */

public typealias UsdGeomGprim = Pixar.UsdGeomGprim

public extension UsdGeom
{
  /// Base class for all geometric primitives.
  typealias Gprim = UsdGeomGprim

  /// What ``Gprim`` shares with the schemas that build on it.
  protocol GprimSchema: UsdGeom.BoundableSchema, Usd.Namespaces.HasPrimvars
  {}
}

public extension UsdGeom.Gprim
{
  /// The values the schema allows for `orientation`.
  struct Orientation: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let rightHanded = Self("rightHanded")
    public static let leftHanded = Self("leftHanded")

    public static let allCases: [Self] = [.rightHanded, .leftHanded]
  }
}

private enum UsdGeomGprimKeys
{
  static let primvars_displayColor = Usd.Property<Vt.Vec3fArray?>("primvars:displayColor", .color3fArray, nil)
  static let primvars_displayOpacity = Usd.Property<Vt.FloatArray?>("primvars:displayOpacity", .floatArray, nil)
  static let doubleSided = Usd.UniformProperty<Bool>("doubleSided", .bool, false)
  static let orientation = Usd.UniformProperty<UsdGeom.Gprim.Orientation>("orientation", .token, .rightHanded)
}

extension UsdGeom.Gprim: UsdGeom.GprimSchema
{
  public static let schemaType = Tf.Token("Gprim")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdGeom.GprimSchema
{
  /// Although some renderers treat all parametric or polygonal surfaces as if they were effectively
  /// laminae with outward-facing normals on both sides, some renderers derive significant
  /// optimizations by considering these surfaces to have only a single outward side, typically
  /// determined by control-point winding order and/or orientation. By doing so they can perform
  /// "backface culling" to avoid drawing the many polygons of most closed surfaces that face away
  /// from the viewer.
  var doubleSided: Usd.UniformProperty<Bool>
  {
    UsdGeomGprimKeys.doubleSided
  }

  /// Orientation specifies whether the gprim's surface normal should be computed using the right hand
  /// rule, or the left hand rule. Please see UsdGeom_WindingOrder for a deeper explanation and
  /// generalization of orientation to composed scenes with transformation hierarchies.
  var orientation: Usd.UniformProperty<UsdGeom.Gprim.Orientation>
  {
    UsdGeomGprimKeys.orientation
  }
}

public extension Usd.Properties.Primvars.Keys where Holder: UsdGeom.GprimSchema
{
  /// It is useful to have an "official" colorSet that can be used as a display or modeling color,
  /// even in the absence of any specified shader for a gprim. DisplayColor serves this role; because
  /// it is a UsdGeomPrimvar, it can also be used as a gprim override for any shader that consumes a
  /// displayColor parameter.
  var displayColor: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomGprimKeys.primvars_displayColor
  }

  /// Companion to displayColor that specifies opacity, broken out as an independent attribute rather
  /// than an rgba color, both so that each can be independently overridden, and because shaders
  /// rarely consume rgba parameters.
  var displayOpacity: Usd.Property<Vt.FloatArray?>
  {
    UsdGeomGprimKeys.primvars_displayOpacity
  }
}

/* ----- Cube. ----- */

public typealias UsdGeomCube = Pixar.UsdGeomCube

public extension UsdGeom
{
  /// Defines a primitive rectilinear cube centered at the origin.
  typealias Cube = UsdGeomCube
}

private enum UsdGeomCubeKeys
{
  static let size = Usd.Property<Double>("size", .double, 2.0)
}

extension UsdGeom.Cube: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Cube")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Cube
{
  /// Indicates the length of each edge of the cube. If you author size you must also author extent.
  var size: Usd.Property<Double>
  {
    UsdGeomCubeKeys.size
  }
}

/* ----- Sphere. ----- */

public typealias UsdGeomSphere = Pixar.UsdGeomSphere

public extension UsdGeom
{
  /// Defines a primitive sphere centered at the origin.
  typealias Sphere = UsdGeomSphere
}

private enum UsdGeomSphereKeys
{
  static let radius = Usd.Property<Double>("radius", .double, 1.0)
}

extension UsdGeom.Sphere: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Sphere")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Sphere
{
  /// Indicates the sphere's radius. If you author radius you must also author extent.
  var radius: Usd.Property<Double>
  {
    UsdGeomSphereKeys.radius
  }
}

/* ----- Cylinder. ----- */

public typealias UsdGeomCylinder = Pixar.UsdGeomCylinder

public extension UsdGeom
{
  /// Defines a primitive cylinder with closed ends, centered at the origin, whose spine is along the
  /// specified axis.
  typealias Cylinder = UsdGeomCylinder
}

public extension UsdGeom.Cylinder
{
  /// The values the schema allows for `axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdGeomCylinderKeys
{
  static let height = Usd.Property<Double>("height", .double, 2)
  static let radius = Usd.Property<Double>("radius", .double, 1.0)
  static let axis = Usd.UniformProperty<UsdGeom.Cylinder.Axis>("axis", .token, .z)
}

extension UsdGeom.Cylinder: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Cylinder")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Cylinder
{
  /// The size of the cylinder's spine along the specified axis. If you author height you must also
  /// author extent.
  var height: Usd.Property<Double>
  {
    UsdGeomCylinderKeys.height
  }

  /// The radius of the cylinder. If you author radius you must also author extent.
  var radius: Usd.Property<Double>
  {
    UsdGeomCylinderKeys.radius
  }

  /// The axis along which the spine of the cylinder is aligned
  var axis: Usd.UniformProperty<UsdGeom.Cylinder.Axis>
  {
    UsdGeomCylinderKeys.axis
  }
}

/* ----- Capsule. ----- */

public typealias UsdGeomCapsule = Pixar.UsdGeomCapsule

public extension UsdGeom
{
  /// Defines a primitive capsule, i.e. a cylinder capped by two half spheres, centered at the origin,
  /// whose spine is along the specified axis. The spherical cap heights (sagitta) of the two endcaps
  /// are a function of the relative radii of the endcaps, such that cylinder tangent and sphere
  /// tangent are coincident and maintain C1 continuity.
  typealias Capsule = UsdGeomCapsule
}

public extension UsdGeom.Capsule
{
  /// The values the schema allows for `axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdGeomCapsuleKeys
{
  static let height = Usd.Property<Double>("height", .double, 1.0)
  static let radius = Usd.Property<Double>("radius", .double, 0.5)
  static let axis = Usd.UniformProperty<UsdGeom.Capsule.Axis>("axis", .token, .z)
}

extension UsdGeom.Capsule: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Capsule")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Capsule
{
  /// The length of the capsule's spine along the specified axis excluding the size of the two half
  /// spheres, i.e. the length of the cylinder portion of the capsule. If you author height you must
  /// also author extent. GetExtentAttr()
  var height: Usd.Property<Double>
  {
    UsdGeomCapsuleKeys.height
  }

  /// The radius of the capsule. If you author radius you must also author extent.
  var radius: Usd.Property<Double>
  {
    UsdGeomCapsuleKeys.radius
  }

  /// The axis along which the spine of the capsule is aligned
  var axis: Usd.UniformProperty<UsdGeom.Capsule.Axis>
  {
    UsdGeomCapsuleKeys.axis
  }
}

/* ----- Cone. ----- */

public typealias UsdGeomCone = Pixar.UsdGeomCone

public extension UsdGeom
{
  /// Defines a primitive cone, centered at the origin, whose spine is along the specified axis, with
  /// the apex of the cone pointing in the direction of the positive axis.
  typealias Cone = UsdGeomCone
}

public extension UsdGeom.Cone
{
  /// The values the schema allows for `axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdGeomConeKeys
{
  static let height = Usd.Property<Double>("height", .double, 2.0)
  static let radius = Usd.Property<Double>("radius", .double, 1.0)
  static let axis = Usd.UniformProperty<UsdGeom.Cone.Axis>("axis", .token, .z)
}

extension UsdGeom.Cone: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Cone")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Cone
{
  /// The length of the cone's spine along the specified axis. If you author height you must also
  /// author extent.
  var height: Usd.Property<Double>
  {
    UsdGeomConeKeys.height
  }

  /// The radius of the cone. If you author radius you must also author extent.
  var radius: Usd.Property<Double>
  {
    UsdGeomConeKeys.radius
  }

  /// The axis along which the spine of the cone is aligned
  var axis: Usd.UniformProperty<UsdGeom.Cone.Axis>
  {
    UsdGeomConeKeys.axis
  }
}

/* ----- Cylinder_1. ----- */

public typealias UsdGeomCylinder_1 = Pixar.UsdGeomCylinder_1

public extension UsdGeom
{
  /// Defines a primitive cylinder with closed ends, centered at the origin, whose spine is along the
  /// specified axis, with a pair of radii describing the size of the end points.
  typealias Cylinder_1 = UsdGeomCylinder_1
}

public extension UsdGeom.Cylinder_1
{
  /// The values the schema allows for `axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdGeomCylinder_1Keys
{
  static let height = Usd.Property<Double>("height", .double, 2)
  static let radiusTop = Usd.Property<Double>("radiusTop", .double, 1.0)
  static let radiusBottom = Usd.Property<Double>("radiusBottom", .double, 1.0)
  static let axis = Usd.UniformProperty<UsdGeom.Cylinder_1.Axis>("axis", .token, .z)
}

extension UsdGeom.Cylinder_1: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Cylinder_1")
  public static let schemaFamily = Tf.Token("Cylinder")
  public static let schemaVersion: UInt32 = 1

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Cylinder_1
{
  /// The length of the cylinder's spine along the specified axis. If you author height you must also
  /// author extent.
  var height: Usd.Property<Double>
  {
    UsdGeomCylinder_1Keys.height
  }

  /// The radius of the top of the cylinder - i.e. the face located along the positive axis. If you
  /// author radiusTop you must also author extent.
  var radiusTop: Usd.Property<Double>
  {
    UsdGeomCylinder_1Keys.radiusTop
  }

  /// The radius of the bottom of the cylinder - i.e. the face point located along the negative axis.
  /// If you author radiusBottom you must also author extent.
  var radiusBottom: Usd.Property<Double>
  {
    UsdGeomCylinder_1Keys.radiusBottom
  }

  /// The axis along which the spine of the cylinder is aligned
  var axis: Usd.UniformProperty<UsdGeom.Cylinder_1.Axis>
  {
    UsdGeomCylinder_1Keys.axis
  }
}

/* ----- Capsule_1. ----- */

public typealias UsdGeomCapsule_1 = Pixar.UsdGeomCapsule_1

public extension UsdGeom
{
  /// Defines a primitive capsule, i.e. a cylinder capped by two half spheres, with potentially
  /// different radii, centered at the origin, and whose spine is along the specified axis. The
  /// spherical cap heights (sagitta) of the two endcaps are a function of the relative radii of the
  /// endcaps, such that cylinder tangent and sphere tangent are coincident and maintain C1
  /// continuity.
  typealias Capsule_1 = UsdGeomCapsule_1
}

public extension UsdGeom.Capsule_1
{
  /// The values the schema allows for `axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdGeomCapsule_1Keys
{
  static let height = Usd.Property<Double>("height", .double, 1.0)
  static let radiusTop = Usd.Property<Double>("radiusTop", .double, 0.5)
  static let radiusBottom = Usd.Property<Double>("radiusBottom", .double, 0.5)
  static let axis = Usd.UniformProperty<UsdGeom.Capsule_1.Axis>("axis", .token, .z)
}

extension UsdGeom.Capsule_1: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Capsule_1")
  public static let schemaFamily = Tf.Token("Capsule")
  public static let schemaVersion: UInt32 = 1

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Capsule_1
{
  /// The length of the capsule's spine along the specified axis excluding the size of the two half
  /// spheres, i.e. the length of the cylinder portion of the capsule. If you author height you must
  /// also author extent. GetExtentAttr()
  var height: Usd.Property<Double>
  {
    UsdGeomCapsule_1Keys.height
  }

  /// The radius of the capping sphere at the top of the capsule - i.e. the sphere in the direction of
  /// the positive axis. If you author radius you must also author extent.
  var radiusTop: Usd.Property<Double>
  {
    UsdGeomCapsule_1Keys.radiusTop
  }

  /// The radius of the capping sphere at the bottom of the capsule - i.e. the sphere located in the
  /// direction of the negative axis. If you author radius you must also author extent.
  var radiusBottom: Usd.Property<Double>
  {
    UsdGeomCapsule_1Keys.radiusBottom
  }

  /// The axis along which the spine of the capsule is aligned
  var axis: Usd.UniformProperty<UsdGeom.Capsule_1.Axis>
  {
    UsdGeomCapsule_1Keys.axis
  }
}

/* ----- Plane. ----- */

public typealias UsdGeomPlane = Pixar.UsdGeomPlane

public extension UsdGeom
{
  /// Defines a primitive plane, centered at the origin, and is defined by a cardinal axis, width, and
  /// length. The plane is double-sided by default.
  typealias Plane = UsdGeomPlane
}

public extension UsdGeom.Plane
{
  /// The values the schema allows for `axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdGeomPlaneKeys
{
  static let width = Usd.Property<Double>("width", .double, 2.0)
  static let length = Usd.Property<Double>("length", .double, 2.0)
  static let axis = Usd.UniformProperty<UsdGeom.Plane.Axis>("axis", .token, .z)
}

extension UsdGeom.Plane: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Plane")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Plane
{
  /// The width of the plane, which aligns to the x-axis when axis is 'Z' or 'Y', or to the z-axis
  /// when axis is 'X'. If you author width you must also author extent.
  var width: Usd.Property<Double>
  {
    UsdGeomPlaneKeys.width
  }

  /// The length of the plane, which aligns to the y-axis when axis is 'Z' or 'X', or to the z-axis
  /// when axis is 'Y'. If you author length you must also author extent.
  var length: Usd.Property<Double>
  {
    UsdGeomPlaneKeys.length
  }

  /// The axis along which the surface of the plane is aligned. When set to 'Z' the plane is in the
  /// xy-plane; when axis is 'X' the plane is in the yz-plane, and when axis is 'Y' the plane is in
  /// the xz-plane.
  var axis: Usd.UniformProperty<UsdGeom.Plane.Axis>
  {
    UsdGeomPlaneKeys.axis
  }
}

/* ----- PointBased. ----- */

public typealias UsdGeomPointBased = Pixar.UsdGeomPointBased

public extension UsdGeom
{
  /// Base class for all UsdGeomGprims that possess points, providing common attributes such as
  /// normals and velocities.
  typealias PointBased = UsdGeomPointBased

  /// What ``PointBased`` shares with the schemas that build on it.
  protocol PointBasedSchema: UsdGeom.GprimSchema
  {}
}

private enum UsdGeomPointBasedKeys
{
  static let points = Usd.Property<Vt.Vec3fArray?>("points", .point3fArray, nil)
  static let velocities = Usd.Property<Vt.Vec3fArray?>("velocities", .vector3fArray, nil)
  static let accelerations = Usd.Property<Vt.Vec3fArray?>("accelerations", .vector3fArray, nil)
  static let normals = Usd.Property<Vt.Vec3fArray?>("normals", .normal3fArray, nil)
}

extension UsdGeom.PointBased: UsdGeom.PointBasedSchema
{
  public static let schemaType = Tf.Token("PointBased")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdGeom.PointBasedSchema
{
  /// The primary geometry attribute for all PointBased primitives, describes points in (local) space.
  var points: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointBasedKeys.points
  }

  /// If provided, 'velocities' should be used by renderers to
  var velocities: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointBasedKeys.velocities
  }

  /// If provided, 'accelerations' should be used with velocities to compute positions between samples
  /// for the 'points' attribute rather than interpolating between neighboring 'points' samples.
  /// Acceleration is measured in position units per second-squared. To convert to position units per
  /// squared UsdTimeCode, divide by the square of UsdStage::GetTimeCodesPerSecond().
  var accelerations: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointBasedKeys.accelerations
  }

  /// Provide an object-space orientation for individual points, which, depending on subclass, may
  /// define a surface, curve, or free points. Note that 'normals' should not be authored on any Mesh
  /// that is subdivided, since the subdivision algorithm will define its own normals. 'normals' is
  /// not a generic primvar, but the number of elements in this attribute will be determined by its
  /// 'interpolation'. See SetNormalsInterpolation() . If 'normals' and 'primvars:normals' are both
  /// specified, the latter has precedence.
  var normals: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointBasedKeys.normals
  }
}

/* ----- Mesh. ----- */

public typealias UsdGeomMesh = Pixar.UsdGeomMesh

public extension UsdGeom
{
  /// Encodes a mesh with optional subdivision properties and features.
  typealias Mesh = UsdGeomMesh
}

public extension UsdGeom.Mesh
{
  /// The values the schema allows for `subdivisionScheme`.
  struct SubdivisionScheme: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let catmullClark = Self("catmullClark")
    public static let loop = Self("loop")
    public static let bilinear = Self("bilinear")
    public static let `none` = Self("none")

    public static let allCases: [Self] = [.catmullClark, .loop, .bilinear, .none]
  }

  /// The values the schema allows for `interpolateBoundary`.
  struct InterpolateBoundary: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let `none` = Self("none")
    public static let edgeOnly = Self("edgeOnly")
    public static let edgeAndCorner = Self("edgeAndCorner")

    public static let allCases: [Self] = [.none, .edgeOnly, .edgeAndCorner]
  }

  /// The values the schema allows for `faceVaryingLinearInterpolation`.
  struct FaceVaryingLinearInterpolation: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let `none` = Self("none")
    public static let cornersOnly = Self("cornersOnly")
    public static let cornersPlus1 = Self("cornersPlus1")
    public static let cornersPlus2 = Self("cornersPlus2")
    public static let boundaries = Self("boundaries")
    public static let all = Self("all")

    public static let allCases: [Self] = [.none, .cornersOnly, .cornersPlus1, .cornersPlus2, .boundaries, .all]
  }

  /// The values the schema allows for `triangleSubdivisionRule`.
  struct TriangleSubdivisionRule: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let catmullClark = Self("catmullClark")
    public static let smooth = Self("smooth")

    public static let allCases: [Self] = [.catmullClark, .smooth]
  }
}

private enum UsdGeomMeshKeys
{
  static let faceVertexIndices = Usd.Property<Vt.IntArray?>("faceVertexIndices", .intArray, nil)
  static let faceVertexCounts = Usd.Property<Vt.IntArray?>("faceVertexCounts", .intArray, nil)
  static let subdivisionScheme = Usd.UniformProperty<UsdGeom.Mesh.SubdivisionScheme>("subdivisionScheme", .token, .catmullClark)
  static let interpolateBoundary = Usd.Property<UsdGeom.Mesh.InterpolateBoundary>("interpolateBoundary", .token, .edgeAndCorner)
  static let faceVaryingLinearInterpolation = Usd.Property<UsdGeom.Mesh.FaceVaryingLinearInterpolation>("faceVaryingLinearInterpolation", .token, .cornersPlus1)
  static let triangleSubdivisionRule = Usd.Property<UsdGeom.Mesh.TriangleSubdivisionRule>("triangleSubdivisionRule", .token, .catmullClark)
  static let holeIndices = Usd.Property<Vt.IntArray>("holeIndices", .intArray, [])
  static let cornerIndices = Usd.Property<Vt.IntArray>("cornerIndices", .intArray, [])
  static let cornerSharpnesses = Usd.Property<Vt.FloatArray>("cornerSharpnesses", .floatArray, [])
  static let creaseIndices = Usd.Property<Vt.IntArray>("creaseIndices", .intArray, [])
  static let creaseLengths = Usd.Property<Vt.IntArray>("creaseLengths", .intArray, [])
  static let creaseSharpnesses = Usd.Property<Vt.FloatArray>("creaseSharpnesses", .floatArray, [])
}

extension UsdGeom.Mesh: UsdGeom.PointBasedSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Mesh")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Mesh
{
  /// Flat list of the index (into the _points_ attribute) of each vertex of each face in the mesh. If
  /// this attribute has more than one timeSample, the mesh is considered to be topologically varying.
  var faceVertexIndices: Usd.Property<Vt.IntArray?>
  {
    UsdGeomMeshKeys.faceVertexIndices
  }

  /// Provides the number of vertices in each face of the mesh, which is also the number of
  /// consecutive indices in _faceVertexIndices_ that define the face. The length of this attribute is
  /// the number of faces in the mesh. If this attribute has more than one timeSample, the mesh is
  /// considered to be topologically varying.
  var faceVertexCounts: Usd.Property<Vt.IntArray?>
  {
    UsdGeomMeshKeys.faceVertexCounts
  }

  /// The subdivision scheme to be applied to the surface. Valid values are:
  var subdivisionScheme: Usd.UniformProperty<UsdGeom.Mesh.SubdivisionScheme>
  {
    UsdGeomMeshKeys.subdivisionScheme
  }

  /// Specifies how subdivision is applied for faces adjacent to boundary edges and boundary points.
  /// Valid values correspond to choices available in OpenSubdiv:
  var interpolateBoundary: Usd.Property<UsdGeom.Mesh.InterpolateBoundary>
  {
    UsdGeomMeshKeys.interpolateBoundary
  }

  /// Specifies how elements of a primvar of interpolation type "faceVarying" are interpolated for
  /// subdivision surfaces. Interpolation can be as smooth as a "vertex" primvar or constrained to be
  /// linear at features specified by several options. Valid values correspond to choices available in
  /// OpenSubdiv:
  var faceVaryingLinearInterpolation: Usd.Property<UsdGeom.Mesh.FaceVaryingLinearInterpolation>
  {
    UsdGeomMeshKeys.faceVaryingLinearInterpolation
  }

  /// Specifies an option to the subdivision rules for the Catmull-Clark scheme to try and improve
  /// undesirable artifacts when subdividing triangles. Valid values are "catmullClark" for the
  /// standard rules (the default) and "smooth" for the improvement.
  var triangleSubdivisionRule: Usd.Property<UsdGeom.Mesh.TriangleSubdivisionRule>
  {
    UsdGeomMeshKeys.triangleSubdivisionRule
  }

  /// The indices of all faces that should be treated as holes, i.e. made invisible. This is
  /// traditionally a feature of subdivision surfaces and not generally applied to polygonal meshes.
  var holeIndices: Usd.Property<Vt.IntArray>
  {
    UsdGeomMeshKeys.holeIndices
  }

  /// The indices of points for which a corresponding sharpness value is specified in
  /// _cornerSharpnesses_ (so the size of this array must match that of _cornerSharpnesses_).
  var cornerIndices: Usd.Property<Vt.IntArray>
  {
    UsdGeomMeshKeys.cornerIndices
  }

  /// The sharpness values associated with a corresponding set of points specified in _cornerIndices_
  /// (so the size of this array must match that of _cornerIndices_). Use the constant
  /// `SHARPNESS_INFINITE` for a perfectly sharp corner.
  var cornerSharpnesses: Usd.Property<Vt.FloatArray>
  {
    UsdGeomMeshKeys.cornerSharpnesses
  }

  /// The indices of points grouped into sets of successive pairs that identify edges to be creased.
  /// The size of this array must be equal to the sum of all elements of the _creaseLengths_
  /// attribute.
  var creaseIndices: Usd.Property<Vt.IntArray>
  {
    UsdGeomMeshKeys.creaseIndices
  }

  /// The length of this array specifies the number of creases (sets of adjacent sharpened edges) on
  /// the mesh. Each element gives the number of points of each crease, whose indices are successively
  /// laid out in the _creaseIndices_ attribute. Since each crease must be at least one edge long,
  /// each element of this array must be at least two.
  var creaseLengths: Usd.Property<Vt.IntArray>
  {
    UsdGeomMeshKeys.creaseLengths
  }

  /// The per-crease or per-edge sharpness values for all creases. Since _creaseLengths_ encodes the
  /// number of points in each crease, the number of elements in this array will be either
  /// len(creaseLengths) or the sum over all X of (creaseLengths[X] - 1). Note that while the RI spec
  /// allows each crease to have either a single sharpness or a value per-edge, USD will encode either
  /// a single sharpness per crease on a mesh, or sharpnesses for all edges making up the creases on a
  /// mesh. Use the constant `SHARPNESS_INFINITE` for a perfectly sharp crease.
  var creaseSharpnesses: Usd.Property<Vt.FloatArray>
  {
    UsdGeomMeshKeys.creaseSharpnesses
  }
}

/* ----- TetMesh. ----- */

public typealias UsdGeomTetMesh = Pixar.UsdGeomTetMesh

public extension UsdGeom
{
  /// Encodes a tetrahedral mesh. A tetrahedral mesh is defined as a set of tetrahedra. Each
  /// tetrahedron is defined by a set of 4 points, with the triangles of the tetrahedron determined
  /// from these 4 points as described in the tetVertexIndices attribute description. The mesh surface
  /// faces are encoded as triangles. Surface faces must be provided for consumers that need to do
  /// surface calculations, such as renderers or consumers using physics attachments. Both tetrahedra
  /// and surface face definitions use indices into the TetMesh's points attribute, inherited from
  /// UsdGeomPointBased.
  typealias TetMesh = UsdGeomTetMesh
}

private enum UsdGeomTetMeshKeys
{
  static let tetVertexIndices = Usd.Property<Vt.Vec4iArray?>("tetVertexIndices", .int4Array, nil)
  static let surfaceFaceVertexIndices = Usd.Property<Vt.Vec3iArray?>("surfaceFaceVertexIndices", .int3Array, nil)
}

extension UsdGeom.TetMesh: UsdGeom.PointBasedSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("TetMesh")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.TetMesh
{
  /// Flat list of the index (into the points attribute) of each vertex of each tetrahedron in the
  /// mesh. Each int4 corresponds to the indices of a single tetrahedron. Users should set the
  /// orientation attribute of UsdGeomPrim accordingly. That is if the orientation is "rightHanded",
  /// the CCW face ordering of a tetrahedron is [123],[032],[013],[021] with respect to the int4. This
  /// results in the normals facing outward from the center of the tetrahedron. The following diagram
  /// shows the face ordering of an unwrapped tetrahedron with "rightHanded" orientation.
  var tetVertexIndices: Usd.Property<Vt.Vec4iArray?>
  {
    UsdGeomTetMeshKeys.tetVertexIndices
  }

  /// surfaceFaceVertexIndices defines the triangle surface faces indices wrt. points of the tetmesh
  /// surface. Again the orientation attribute inherited from UsdGeomPrim should be set accordingly.
  /// The orientation for faces of tetrahedra and surface faces must match.
  var surfaceFaceVertexIndices: Usd.Property<Vt.Vec3iArray?>
  {
    UsdGeomTetMeshKeys.surfaceFaceVertexIndices
  }
}

/* ----- GeomSubset. ----- */

public typealias UsdGeomSubset = Pixar.UsdGeomSubset

public extension UsdGeom
{
  /// Encodes a subset of a piece of geometry (i.e. a UsdGeomImageable) as a set of indices. Currently
  /// supports encoding subsets of faces, points, edges, segments, and tetrahedrons.
  typealias Subset = UsdGeomSubset
}

public extension UsdGeom.Subset
{
  /// The values the schema allows for `elementType`.
  struct ElementType: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let face = Self("face")
    public static let point = Self("point")
    public static let edge = Self("edge")
    public static let segment = Self("segment")
    public static let tetrahedron = Self("tetrahedron")

    public static let allCases: [Self] = [.face, .point, .edge, .segment, .tetrahedron]
  }
}

private enum UsdGeomSubsetKeys
{
  static let elementType = Usd.UniformProperty<UsdGeom.Subset.ElementType>("elementType", .token, .face)
  static let indices = Usd.Property<Vt.IntArray>("indices", .intArray, [])
  static let familyName = Usd.UniformProperty<Tf.Token>("familyName", .token, Tf.Token(""))
}

extension UsdGeom.Subset: Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("GeomSubset")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Subset
{
  /// The type of element that the indices target. "elementType" can have one of the following values:
  /// face: Identifies faces on a Gprim's surface. For a UsdGeomMesh, each element of the _indices_
  /// attribute would refer to an element of the Mesh's _faceVertexCounts_ attribute. For a
  /// UsdGeomTetMesh, each element of the _indices_ attribute would refer to an element of the
  /// TetMesh's _surfaceFaceVertexIndices_ attribute. point: for any UsdGeomPointBased, each element
  /// of the _indices_ attribute would refer to an element of the Gprim's _points_ attribute edge: for
  /// any UsdGeomMesh, each pair of elements in the _indices_ attribute would refer to a pair of
  /// elements of the Mesh's _points_ attribute that are connected as an implicit edge on the Mesh.
  /// These edges are derived from the Mesh's _faceVertexIndices_ attribute. Edges are not currently
  /// defined for a UsdGeomTetMesh, but could be derived from all tetrahedron edges or surface face
  /// edges only if a specific use-case arises. segment: for any UsdGeomBasisCurves, each pair of
  /// elements in the _indices_ attribute would refer to a pair of indices (_curveIndex_,
  /// _segmentIndex_) where _curveIndex_ is the position of the specified curve in the Curve's
  /// _curveVertexCounts_ attribute, and _segmentIndex_ is the index of the segment within that curve.
  /// tetrahedron: for any UsdGeomTetMesh, each element of the _indices_ attribute would refer to an
  /// element of the TetMesh's _tetVertexIndices_ attribute.
  var elementType: Usd.UniformProperty<UsdGeom.Subset.ElementType>
  {
    UsdGeomSubsetKeys.elementType
  }

  /// The set of indices identifying elements included in this subset. The indices need not be sorted,
  /// but the same element should not be identfied more than once. Indices sampled at a given time are
  /// invalid if outside the range [0, elementCount) for the elements sampled from the parent
  /// geometric prim at the same time.
  var indices: Usd.Property<Vt.IntArray>
  {
    UsdGeomSubsetKeys.indices
  }

  /// The name of the family of subsets that this subset belongs to. This is optional and is primarily
  /// useful when there are multiple families of subsets under a geometric prim. In some cases, this
  /// could also be used for achieving proper roundtripping of subset data between DCC apps. When
  /// multiple subsets belonging to a prim have the same familyName, they are said to belong to the
  /// family. A familyType value can be encoded on the owner of a family of subsets as a token using
  /// the static method UsdGeomSubset::SetFamilyType(). "familyType" can have one of the following
  /// values: UsdGeomTokens->partition: implies that every element of the whole geometry appears
  /// exactly once in only one of the subsets belonging to the family. UsdGeomTokens->nonOverlapping:
  /// an element that appears in one subset may not appear in any other subset belonging to the
  /// family, and appears only once in the subset in which it appears. UsdGeomTokens->unrestricted:
  /// implies that there are no restrictions w.r.t. the membership of elements in the subsets. They
  /// could be overlapping and the union of all subsets in the family may not represent the whole. The
  /// validity of subset data is not enforced by the authoring APIs, however they can be checked using
  /// UsdGeomSubset::ValidateFamily().
  var familyName: Usd.UniformProperty<Tf.Token>
  {
    UsdGeomSubsetKeys.familyName
  }
}

/* ----- NurbsPatch. ----- */

public typealias UsdGeomNurbsPatch = Pixar.UsdGeomNurbsPatch

public extension UsdGeom
{
  /// Encodes a rational or polynomial non-uniform B-spline surface, with optional trim curves.
  typealias NurbsPatch = UsdGeomNurbsPatch
}

public extension UsdGeom.NurbsPatch
{
  /// The values the schema allows for `uForm`.
  struct UForm: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let open = Self("open")
    public static let closed = Self("closed")
    public static let periodic = Self("periodic")

    public static let allCases: [Self] = [.open, .closed, .periodic]
  }

  /// The values the schema allows for `vForm`.
  struct VForm: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let open = Self("open")
    public static let closed = Self("closed")
    public static let periodic = Self("periodic")

    public static let allCases: [Self] = [.open, .closed, .periodic]
  }
}

private enum UsdGeomNurbsPatchKeys
{
  static let uVertexCount = Usd.Property<Int32?>("uVertexCount", .int, nil)
  static let vVertexCount = Usd.Property<Int32?>("vVertexCount", .int, nil)
  static let uOrder = Usd.Property<Int32?>("uOrder", .int, nil)
  static let vOrder = Usd.Property<Int32?>("vOrder", .int, nil)
  static let uKnots = Usd.Property<Vt.DoubleArray?>("uKnots", .doubleArray, nil)
  static let vKnots = Usd.Property<Vt.DoubleArray?>("vKnots", .doubleArray, nil)
  static let uForm = Usd.UniformProperty<UsdGeom.NurbsPatch.UForm>("uForm", .token, .open)
  static let vForm = Usd.UniformProperty<UsdGeom.NurbsPatch.VForm>("vForm", .token, .open)
  static let uRange = Usd.Property<Gf.Vec2d?>("uRange", .double2, nil)
  static let vRange = Usd.Property<Gf.Vec2d?>("vRange", .double2, nil)
  static let pointWeights = Usd.Property<Vt.DoubleArray?>("pointWeights", .doubleArray, nil)
  static let trimCurve_counts = Usd.Property<Vt.IntArray?>("trimCurve:counts", .intArray, nil)
  static let trimCurve_orders = Usd.Property<Vt.IntArray?>("trimCurve:orders", .intArray, nil)
  static let trimCurve_vertexCounts = Usd.Property<Vt.IntArray?>("trimCurve:vertexCounts", .intArray, nil)
  static let trimCurve_knots = Usd.Property<Vt.DoubleArray?>("trimCurve:knots", .doubleArray, nil)
  static let trimCurve_ranges = Usd.Property<Vt.Vec2dArray?>("trimCurve:ranges", .double2Array, nil)
  static let trimCurve_points = Usd.Property<Vt.Vec3dArray?>("trimCurve:points", .double3Array, nil)
}

extension UsdGeom.NurbsPatch: UsdGeom.PointBasedSchema, Usd.ConcreteSchema, Usd.Namespaces.HasTrimCurve
{
  public static let schemaType = Tf.Token("NurbsPatch")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.NurbsPatch
{
  /// Number of vertices in the U direction. Should be at least as large as uOrder.
  var uVertexCount: Usd.Property<Int32?>
  {
    UsdGeomNurbsPatchKeys.uVertexCount
  }

  /// Number of vertices in the V direction. Should be at least as large as vOrder.
  var vVertexCount: Usd.Property<Int32?>
  {
    UsdGeomNurbsPatchKeys.vVertexCount
  }

  /// Order in the U direction. Order must be positive and is equal to the degree of the polynomial
  /// basis to be evaluated, plus 1.
  var uOrder: Usd.Property<Int32?>
  {
    UsdGeomNurbsPatchKeys.uOrder
  }

  /// Order in the V direction. Order must be positive and is equal to the degree of the polynomial
  /// basis to be evaluated, plus 1.
  var vOrder: Usd.Property<Int32?>
  {
    UsdGeomNurbsPatchKeys.vOrder
  }

  /// Knot vector for U direction providing U parameterization. The length of this array must be (
  /// uVertexCount + uOrder ), and its entries must take on monotonically increasing values.
  var uKnots: Usd.Property<Vt.DoubleArray?>
  {
    UsdGeomNurbsPatchKeys.uKnots
  }

  /// Knot vector for V direction providing U parameterization. The length of this array must be (
  /// vVertexCount + vOrder ), and its entries must take on monotonically increasing values.
  var vKnots: Usd.Property<Vt.DoubleArray?>
  {
    UsdGeomNurbsPatchKeys.vKnots
  }

  /// Interpret the control grid and knot vectors as representing an open, geometrically closed, or
  /// geometrically closed and C2 continuous surface along the U dimension. NurbsPatch Form
  var uForm: Usd.UniformProperty<UsdGeom.NurbsPatch.UForm>
  {
    UsdGeomNurbsPatchKeys.uForm
  }

  /// Interpret the control grid and knot vectors as representing an open, geometrically closed, or
  /// geometrically closed and C2 continuous surface along the V dimension. NurbsPatch Form
  var vForm: Usd.UniformProperty<UsdGeom.NurbsPatch.VForm>
  {
    UsdGeomNurbsPatchKeys.vForm
  }

  /// Provides the minimum and maximum parametric values (as defined by uKnots) over which the surface
  /// is actually defined. The minimum must be less than the maximum, and greater than or equal to the
  /// value of uKnots[uOrder-1]. The maxium must be less than or equal to the last element's value in
  /// uKnots.
  var uRange: Usd.Property<Gf.Vec2d?>
  {
    UsdGeomNurbsPatchKeys.uRange
  }

  /// Provides the minimum and maximum parametric values (as defined by vKnots) over which the surface
  /// is actually defined. The minimum must be less than the maximum, and greater than or equal to the
  /// value of vKnots[vOrder-1]. The maxium must be less than or equal to the last element's value in
  /// vKnots.
  var vRange: Usd.Property<Gf.Vec2d?>
  {
    UsdGeomNurbsPatchKeys.vRange
  }

  /// Optionally provides "w" components for each control point, thus must be the same length as the
  /// points attribute. If authored, the patch will be rational. If unauthored, the patch will be
  /// polynomial, i.e. weight for all points is 1.0. Some DCC's pre-weight the points, but in this
  /// schema, points are not pre-weighted.
  var pointWeights: Usd.Property<Vt.DoubleArray?>
  {
    UsdGeomNurbsPatchKeys.pointWeights
  }
}

public extension Usd.Properties.TrimCurve.Keys where Holder == UsdGeom.NurbsPatch
{
  /// Each element specifies how many curves are present in each "loop" of the trimCurve, and the
  /// length of the array determines how many loops the trimCurve contains. The sum of all elements is
  /// the total nuber of curves in the trim, to which we will refer as nCurves in describing the other
  /// trim attributes.
  var counts: Usd.Property<Vt.IntArray?>
  {
    UsdGeomNurbsPatchKeys.trimCurve_counts
  }

  /// Flat list of orders for each of the nCurves curves.
  var orders: Usd.Property<Vt.IntArray?>
  {
    UsdGeomNurbsPatchKeys.trimCurve_orders
  }

  /// Flat list of number of vertices for each of the nCurves curves.
  var vertexCounts: Usd.Property<Vt.IntArray?>
  {
    UsdGeomNurbsPatchKeys.trimCurve_vertexCounts
  }

  /// Flat list of parametric values for each of the nCurves curves. There will be as many knots as
  /// the sum over all elements of vertexCounts plus the sum over all elements of orders.
  var knots: Usd.Property<Vt.DoubleArray?>
  {
    UsdGeomNurbsPatchKeys.trimCurve_knots
  }

  /// Flat list of minimum and maximum parametric values (as defined by knots) for each of the nCurves
  /// curves.
  var ranges: Usd.Property<Vt.Vec2dArray?>
  {
    UsdGeomNurbsPatchKeys.trimCurve_ranges
  }

  /// Flat list of homogeneous 2D points (u, v, w) that comprise the nCurves curves. The number of
  /// points should be equal to the um over all elements of vertexCounts.
  var points: Usd.Property<Vt.Vec3dArray?>
  {
    UsdGeomNurbsPatchKeys.trimCurve_points
  }
}

/* ----- Curves. ----- */

public typealias UsdGeomCurves = Pixar.UsdGeomCurves

public extension UsdGeom
{
  /// Base class for UsdGeomBasisCurves, UsdGeomNurbsCurves, and UsdGeomHermiteCurves. The BasisCurves
  /// schema is designed to be analagous to offline renderers' notion of batched curves (such as the
  /// classical RIB definition via Basis and Curves statements), while the NurbsCurve schema is
  /// designed to be analgous to the NURBS curves found in packages like Maya and Houdini while
  /// retaining their consistency with the RenderMan specification for NURBS Patches. HermiteCurves
  /// are useful for the interchange of animation guides and paths.
  typealias Curves = UsdGeomCurves

  /// What ``Curves`` shares with the schemas that build on it.
  protocol CurvesSchema: UsdGeom.PointBasedSchema
  {}
}

private enum UsdGeomCurvesKeys
{
  static let curveVertexCounts = Usd.Property<Vt.IntArray?>("curveVertexCounts", .intArray, nil)
  static let widths = Usd.Property<Vt.FloatArray?>("widths", .floatArray, nil)
}

extension UsdGeom.Curves: UsdGeom.CurvesSchema
{
  public static let schemaType = Tf.Token("Curves")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdGeom.CurvesSchema
{
  /// Curves-derived primitives can represent multiple distinct, potentially disconnected curves. The
  /// length of 'curveVertexCounts' gives the number of such curves, and each element describes the
  /// number of vertices in the corresponding curve
  var curveVertexCounts: Usd.Property<Vt.IntArray?>
  {
    UsdGeomCurvesKeys.curveVertexCounts
  }

  /// Provides width specification for the curves, whose application will depend on whether the curve
  /// is oriented (normals are defined for it), in which case widths are "ribbon width", or
  /// unoriented, in which case widths are cylinder width. 'widths' is not a generic Primvar, but the
  /// number of elements in this attribute will be determined by its 'interpolation'. See
  /// SetWidthsInterpolation() . If 'widths' and 'primvars:widths' are both specified, the latter has
  /// precedence.
  var widths: Usd.Property<Vt.FloatArray?>
  {
    UsdGeomCurvesKeys.widths
  }
}

/* ----- BasisCurves. ----- */

public typealias UsdGeomBasisCurves = Pixar.UsdGeomBasisCurves

public extension UsdGeom
{
  /// BasisCurves are a batched curve representation analogous to the classic RIB definition via Basis
  /// and Curves statements. BasisCurves are often used to render dense aggregate geometry like hair
  /// or grass.
  typealias BasisCurves = UsdGeomBasisCurves
}

public extension UsdGeom.BasisCurves
{
  /// The values the schema allows for `type`.
  struct TypeName: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let linear = Self("linear")
    public static let cubic = Self("cubic")

    public static let allCases: [Self] = [.linear, .cubic]
  }

  /// The values the schema allows for `basis`.
  struct Basis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let bezier = Self("bezier")
    public static let bspline = Self("bspline")
    public static let catmullRom = Self("catmullRom")

    public static let allCases: [Self] = [.bezier, .bspline, .catmullRom]
  }

  /// The values the schema allows for `wrap`.
  struct Wrap: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let nonperiodic = Self("nonperiodic")
    public static let periodic = Self("periodic")
    public static let pinned = Self("pinned")

    public static let allCases: [Self] = [.nonperiodic, .periodic, .pinned]
  }
}

private enum UsdGeomBasisCurvesKeys
{
  static let type = Usd.UniformProperty<UsdGeom.BasisCurves.TypeName>("type", .token, .cubic)
  static let basis = Usd.UniformProperty<UsdGeom.BasisCurves.Basis>("basis", .token, .bezier)
  static let wrap = Usd.UniformProperty<UsdGeom.BasisCurves.Wrap>("wrap", .token, .nonperiodic)
}

extension UsdGeom.BasisCurves: UsdGeom.CurvesSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("BasisCurves")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.BasisCurves
{
  /// Linear curves interpolate linearly between two vertices. Cubic curves use a basis matrix with
  /// four vertices to interpolate a segment.
  var type: Usd.UniformProperty<UsdGeom.BasisCurves.TypeName>
  {
    UsdGeomBasisCurvesKeys.type
  }

  /// The basis specifies the vstep and matrix used for cubic interpolation. The 'hermite' and 'power'
  /// tokens have been removed. We've provided UsdGeomHermiteCurves as an alternative for the
  /// 'hermite' basis.
  var basis: Usd.UniformProperty<UsdGeom.BasisCurves.Basis>
  {
    UsdGeomBasisCurvesKeys.basis
  }

  /// If wrap is set to periodic, the curve when rendered will repeat the initial vertices (dependent
  /// on the vstep) to close the curve. If wrap is set to 'pinned', phantom points may be created to
  /// ensure that the curve interpolation starts at P[0] and ends at P[n-1].
  var wrap: Usd.UniformProperty<UsdGeom.BasisCurves.Wrap>
  {
    UsdGeomBasisCurvesKeys.wrap
  }
}

/* ----- NurbsCurves. ----- */

public typealias UsdGeomNurbsCurves = Pixar.UsdGeomNurbsCurves

public extension UsdGeom
{
  /// This schema is analagous to NURBS Curves in packages like Maya and Houdini, often used for
  /// interchange of rigging and modeling curves. Unlike Maya, this curve spec supports batching of
  /// multiple curves into a single prim, widths, and normals in the schema. Additionally, we require
  /// 'numSegments + 2 * degree + 1' knots (2 more than maya does). This is to be more consistent with
  /// RenderMan's NURBS patch specification.
  typealias NurbsCurves = UsdGeomNurbsCurves
}

private enum UsdGeomNurbsCurvesKeys
{
  static let order = Usd.Property<Vt.IntArray>("order", .intArray, [])
  static let knots = Usd.Property<Vt.DoubleArray?>("knots", .doubleArray, nil)
  static let ranges = Usd.Property<Vt.Vec2dArray?>("ranges", .double2Array, nil)
  static let pointWeights = Usd.Property<Vt.DoubleArray?>("pointWeights", .doubleArray, nil)
}

extension UsdGeom.NurbsCurves: UsdGeom.CurvesSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("NurbsCurves")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.NurbsCurves
{
  /// Order of the curve. Order must be positive and is equal to the degree of the polynomial basis to
  /// be evaluated, plus 1. Its value for the 'i'th curve must be less than or equal to
  /// curveVertexCount[i]
  var order: Usd.Property<Vt.IntArray>
  {
    UsdGeomNurbsCurvesKeys.order
  }

  /// Knot vector providing curve parameterization. The length of the slice of the array for the ith
  /// curve must be ( curveVertexCount[i] + order[i] ), and its entries must take on monotonically
  /// increasing values.
  var knots: Usd.Property<Vt.DoubleArray?>
  {
    UsdGeomNurbsCurvesKeys.knots
  }

  /// Provides the minimum and maximum parametric values (as defined by knots) over which the curve is
  /// actually defined. The minimum must be less than the maximum, and greater than or equal to the
  /// value of the knots['i'th curve slice][order[i]-1]. The maxium must be less than or equal to the
  /// last element's value in knots['i'th curve slice]. Range maps to (vmin, vmax) in the RenderMan
  /// spec.
  var ranges: Usd.Property<Vt.Vec2dArray?>
  {
    UsdGeomNurbsCurvesKeys.ranges
  }

  /// Optionally provides "w" components for each control point, thus must be the same length as the
  /// points attribute. If authored, the curve will be rational. If unauthored, the curve will be
  /// polynomial, i.e. weight for all points is 1.0. Some DCC's pre-weight the points, but in this
  /// schema, points are not pre-weighted.
  var pointWeights: Usd.Property<Vt.DoubleArray?>
  {
    UsdGeomNurbsCurvesKeys.pointWeights
  }
}

/* ----- Points. ----- */

public typealias UsdGeomPoints = Pixar.UsdGeomPoints

public extension UsdGeom
{
  /// Points are analogous to the RiPoints spec.
  typealias Points = UsdGeomPoints
}

private enum UsdGeomPointsKeys
{
  static let widths = Usd.Property<Vt.FloatArray?>("widths", .floatArray, nil)
  static let ids = Usd.Property<Vt.Int64Array?>("ids", .int64Array, nil)
}

extension UsdGeom.Points: UsdGeom.PointBasedSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Points")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Points
{
  /// Widths are defined as the diameter of the points, in object space. 'widths' is not a generic
  /// Primvar, but the number of elements in this attribute will be determined by its 'interpolation'.
  /// See SetWidthsInterpolation() . If 'widths' and 'primvars:widths' are both specified, the latter
  /// has precedence.
  var widths: Usd.Property<Vt.FloatArray?>
  {
    UsdGeomPointsKeys.widths
  }

  /// Ids are optional; if authored, the ids array should be the same length as the points array,
  /// specifying (at each timesample if point identities are changing) the id of each point. The type
  /// is signed intentionally, so that clients can encode some binary state on Id'd points without
  /// adding a separate primvar.
  var ids: Usd.Property<Vt.Int64Array?>
  {
    UsdGeomPointsKeys.ids
  }
}

/* ----- PointInstancer. ----- */

public typealias UsdGeomPointInstancer = Pixar.UsdGeomPointInstancer

public extension UsdGeom
{
  /// Encodes vectorized instancing of multiple, potentially animated, prototypes (object/instance
  /// masters), which can be arbitrary prims/subtrees on a UsdStage.
  typealias PointInstancer = UsdGeomPointInstancer
}

private enum UsdGeomPointInstancerKeys
{
  static let prototypes = Usd.RelationshipKey(name: "prototypes")
  static let protoIndices = Usd.Property<Vt.IntArray?>("protoIndices", .intArray, nil)
  static let ids = Usd.Property<Vt.Int64Array?>("ids", .int64Array, nil)
  static let positions = Usd.Property<Vt.Vec3fArray?>("positions", .point3fArray, nil)
  static let orientations = Usd.Property<Vt.QuathArray?>("orientations", .quathArray, nil)
  static let orientationsf = Usd.Property<Vt.QuatfArray?>("orientationsf", .quatfArray, nil)
  static let scales = Usd.Property<Vt.Vec3fArray?>("scales", .float3Array, nil)
  static let velocities = Usd.Property<Vt.Vec3fArray?>("velocities", .vector3fArray, nil)
  static let accelerations = Usd.Property<Vt.Vec3fArray?>("accelerations", .vector3fArray, nil)
  static let angularVelocities = Usd.Property<Vt.Vec3fArray?>("angularVelocities", .vector3fArray, nil)
  static let invisibleIds = Usd.Property<Vt.Int64Array>("invisibleIds", .int64Array, [])
}

extension UsdGeom.PointInstancer: UsdGeom.BoundableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("PointInstancer")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.PointInstancer
{
  /// Required property. Orders and targets the prototype root prims, which can be located anywhere in
  /// the scenegraph that is convenient, although we promote organizing prototypes as children of the
  /// PointInstancer. The position of a prototype in this relationship defines the value an instance
  /// would specify in the protoIndices attribute to instance that prototype. Since relationships are
  /// uniform, this property cannot be animated.
  var prototypes: Usd.RelationshipKey
  {
    UsdGeomPointInstancerKeys.prototypes
  }

  /// Required property. Per-instance index into prototypes relationship that identifies what geometry
  /// should be drawn for each instance. Topology attribute - can be animated, but at a potential
  /// performance impact for streaming.
  var protoIndices: Usd.Property<Vt.IntArray?>
  {
    UsdGeomPointInstancerKeys.protoIndices
  }

  /// Ids are optional; if authored, the ids array should be the same length as the protoIndices
  /// array, specifying (at each timeSample if instance identities are changing) the id of each
  /// instance. The type is signed intentionally, so that clients can encode some binary state on Id'd
  /// instances without adding a separate primvar. See also UsdGeomPointInstancer_varyingTopo
  var ids: Usd.Property<Vt.Int64Array?>
  {
    UsdGeomPointInstancerKeys.ids
  }

  /// Required property. Per-instance position. See also UsdGeomPointInstancer_transform .
  var positions: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointInstancerKeys.positions
  }

  /// If authored, per-instance orientation of each instance about its prototype's origin, represented
  /// as a unit length quaternion, which allows us to encode it with sufficient precision in a compact
  /// GfQuath.
  var orientations: Usd.Property<Vt.QuathArray?>
  {
    UsdGeomPointInstancerKeys.orientations
  }

  /// If authored, per-instance orientation of each instance about its prototype's origin, represented
  /// as a unit length quaternion, encoded as a GfQuatf to support higher precision computations.
  var orientationsf: Usd.Property<Vt.QuatfArray?>
  {
    UsdGeomPointInstancerKeys.orientationsf
  }

  /// If authored, per-instance scale to be applied to each instance, before any rotation is applied.
  var scales: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointInstancerKeys.scales
  }

  /// If provided, per-instance 'velocities' will be used to compute positions between samples for the
  /// 'positions' attribute, rather than interpolating between neighboring 'positions' samples.
  /// Velocities should be considered mandatory if both protoIndices and positions are animated.
  /// Velocity is measured in position units per second, as per most simulation software. To convert
  /// to position units per UsdTimeCode, divide by UsdStage::GetTimeCodesPerSecond().
  var velocities: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointInstancerKeys.velocities
  }

  /// If authored, per-instance 'accelerations' will be used with velocities to compute positions
  /// between samples for the 'positions' attribute rather than interpolating between neighboring
  /// 'positions' samples. Acceleration is measured in position units per second-squared. To convert
  /// to position units per squared UsdTimeCode, divide by the square of
  /// UsdStage::GetTimeCodesPerSecond().
  var accelerations: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointInstancerKeys.accelerations
  }

  /// If authored, per-instance angular velocity vector to be used for interoplating orientations.
  /// Angular velocities should be considered mandatory if both protoIndices and orientations are
  /// animated. Angular velocity is measured in degrees per second. To convert to degrees per
  /// UsdTimeCode, divide by UsdStage::GetTimeCodesPerSecond().
  var angularVelocities: Usd.Property<Vt.Vec3fArray?>
  {
    UsdGeomPointInstancerKeys.angularVelocities
  }

  /// A list of id's to make invisible at the evaluation time. See UsdGeomPointInstancer_invisibleIds
  /// .
  var invisibleIds: Usd.Property<Vt.Int64Array>
  {
    UsdGeomPointInstancerKeys.invisibleIds
  }
}

/* ----- Camera. ----- */

public typealias UsdGeomCamera = Pixar.UsdGeomCamera

public extension UsdGeom
{
  /// Transformable camera.
  typealias Camera = UsdGeomCamera
}

public extension UsdGeom.Camera
{
  /// The values the schema allows for `projection`.
  struct Projection: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let perspective = Self("perspective")
    public static let orthographic = Self("orthographic")

    public static let allCases: [Self] = [.perspective, .orthographic]
  }

  /// The values the schema allows for `stereoRole`.
  struct StereoRole: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let mono = Self("mono")
    public static let left = Self("left")
    public static let right = Self("right")

    public static let allCases: [Self] = [.mono, .left, .right]
  }
}

private enum UsdGeomCameraKeys
{
  static let projection = Usd.Property<UsdGeom.Camera.Projection>("projection", .token, .perspective)
  static let horizontalAperture = Usd.Property<Float>("horizontalAperture", .float, 20.9550)
  static let verticalAperture = Usd.Property<Float>("verticalAperture", .float, 15.2908)
  static let horizontalApertureOffset = Usd.Property<Float>("horizontalApertureOffset", .float, 0.0)
  static let verticalApertureOffset = Usd.Property<Float>("verticalApertureOffset", .float, 0.0)
  static let focalLength = Usd.Property<Float>("focalLength", .float, 50.0)
  static let clippingRange = Usd.Property<Gf.Vec2f>("clippingRange", .float2, Gf.Vec2f(1, 1000000))
  static let clippingPlanes = Usd.Property<Vt.Vec4fArray>("clippingPlanes", .float4Array, [])
  static let fStop = Usd.Property<Float>("fStop", .float, 0.0)
  static let focusDistance = Usd.Property<Float>("focusDistance", .float, 0.0)
  static let stereoRole = Usd.UniformProperty<UsdGeom.Camera.StereoRole>("stereoRole", .token, .mono)
  static let shutter_open = Usd.Property<Double>("shutter:open", .double, 0.0)
  static let shutter_close = Usd.Property<Double>("shutter:close", .double, 0.0)
  static let exposure = Usd.Property<Float>("exposure", .float, 0.0)
  static let exposure_iso = Usd.Property<Float>("exposure:iso", .float, 100.0)
  static let exposure_time = Usd.Property<Float>("exposure:time", .float, 1.0)
  static let exposure_fStop = Usd.Property<Float>("exposure:fStop", .float, 1.0)
  static let exposure_responsivity = Usd.Property<Float>("exposure:responsivity", .float, 1.0)
}

extension UsdGeom.Camera: UsdGeom.XformableSchema, Usd.ConcreteSchema, Usd.Namespaces.HasExposure, Usd.Namespaces.HasShutter
{
  public static let schemaType = Tf.Token("Camera")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.Camera
{
  var projection: Usd.Property<UsdGeom.Camera.Projection>
  {
    UsdGeomCameraKeys.projection
  }

  /// Horizontal aperture in tenths of a scene unit; see UsdGeom_CameraUnits . Default is the
  /// equivalent of the standard 35mm spherical projector aperture.
  var horizontalAperture: Usd.Property<Float>
  {
    UsdGeomCameraKeys.horizontalAperture
  }

  /// Vertical aperture in tenths of a scene unit; see UsdGeom_CameraUnits . Default is the equivalent
  /// of the standard 35mm spherical projector aperture.
  var verticalAperture: Usd.Property<Float>
  {
    UsdGeomCameraKeys.verticalAperture
  }

  /// Horizontal aperture offset in the same units as horizontalAperture. Defaults to 0.
  var horizontalApertureOffset: Usd.Property<Float>
  {
    UsdGeomCameraKeys.horizontalApertureOffset
  }

  /// Vertical aperture offset in the same units as verticalAperture. Defaults to 0.
  var verticalApertureOffset: Usd.Property<Float>
  {
    UsdGeomCameraKeys.verticalApertureOffset
  }

  /// Perspective focal length in tenths of a scene unit; see UsdGeom_CameraUnits .
  var focalLength: Usd.Property<Float>
  {
    UsdGeomCameraKeys.focalLength
  }

  /// Near and far clipping distances in scene units; see UsdGeom_CameraUnits .
  var clippingRange: Usd.Property<Gf.Vec2f>
  {
    UsdGeomCameraKeys.clippingRange
  }

  /// Additional, arbitrarily oriented clipping planes. A vector (a,b,c,d) encodes a clipping plane
  /// that cuts off (x,y,z) with a * x + b * y + c * z + d * 1 < 0 where (x,y,z) are the coordinates
  /// in the camera's space.
  var clippingPlanes: Usd.Property<Vt.Vec4fArray>
  {
    UsdGeomCameraKeys.clippingPlanes
  }

  /// Lens aperture. Defaults to 0.0, which turns off depth of field effects.
  var fStop: Usd.Property<Float>
  {
    UsdGeomCameraKeys.fStop
  }

  /// Distance from the camera to the focus plane in scene units; see UsdGeom_CameraUnits .
  var focusDistance: Usd.Property<Float>
  {
    UsdGeomCameraKeys.focusDistance
  }

  /// If different from mono, the camera is intended to be the left or right camera of a stereo setup.
  var stereoRole: Usd.UniformProperty<UsdGeom.Camera.StereoRole>
  {
    UsdGeomCameraKeys.stereoRole
  }

  /// Exposure compensation, as a log base-2 value. The default of 0.0 has no effect. A value of 1.0
  /// will double the image-plane intensities in a rendered image; a value of -1.0 will halve them.
  var exposure: Usd.Property<Float>
  {
    UsdGeomCameraKeys.exposure
  }
}

public extension Usd.Properties.Exposure.Keys where Holder == UsdGeom.Camera
{
  /// The speed rating of the sensor or film when calculating exposure. Higher numbers give a brighter
  /// image, lower numbers darker.
  var iso: Usd.Property<Float>
  {
    UsdGeomCameraKeys.exposure_iso
  }

  /// Time in seconds that the sensor is exposed to light when calculating exposure. Longer exposure
  /// times create a brighter image, shorter times darker. Note that shutter:open and shutter:close
  /// model essentially the same property of a physical camera, but are for specifying the size of the
  /// motion blur streak which is for practical purposes useful to keep separate.
  var time: Usd.Property<Float>
  {
    UsdGeomCameraKeys.exposure_time
  }

  /// f-stop of the aperture when calculating exposure. Smaller numbers create a brighter image,
  /// larger numbers darker. Note that the `fStop` attribute also models the diameter of the camera
  /// aperture, but for specifying depth of field. For practical purposes it is useful to keep the
  /// exposure and the depth of field controls separate.
  var fStop: Usd.Property<Float>
  {
    UsdGeomCameraKeys.exposure_fStop
  }

  /// Scalar multiplier representing overall responsivity of the sensor system to light when
  /// calculating exposure. Intended to be used as a per camera/lens system measured scaling value.
  var responsivity: Usd.Property<Float>
  {
    UsdGeomCameraKeys.exposure_responsivity
  }
}

public extension Usd.Properties.Shutter.Keys where Holder == UsdGeom.Camera
{
  /// Frame relative shutter open time in UsdTimeCode units (negative value indicates that the shutter
  /// opens before the current frame time). Used for motion blur.
  var open: Usd.Property<Double>
  {
    UsdGeomCameraKeys.shutter_open
  }

  /// Frame relative shutter close time, analogous comments from shutter:open apply. A value greater
  /// or equal to shutter:open should be authored, otherwise there is no exposure and a renderer
  /// should produce a black image. Used for motion blur.
  var close: Usd.Property<Double>
  {
    UsdGeomCameraKeys.shutter_close
  }
}

/* ----- GeomModelAPI. ----- */

public typealias UsdGeomModelAPI = Pixar.UsdGeomModelAPI

public extension UsdGeom
{
  /// UsdGeomModelAPI extends the generic UsdModelAPI schema with geometry specific concepts such as
  /// cached extents for the entire model, constraint targets, and geometry-inspired extensions to the
  /// payload lofting process.
  typealias ModelAPI = UsdGeomModelAPI
}

public extension UsdGeom.ModelAPI
{
  /// The values the schema allows for `model:drawMode`.
  struct ModelDrawMode: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let origin = Self("origin")
    public static let bounds = Self("bounds")
    public static let cards = Self("cards")
    public static let `default` = Self("default")
    public static let inherited = Self("inherited")

    public static let allCases: [Self] = [.origin, .bounds, .cards, .default, .inherited]
  }

  /// The values the schema allows for `model:cardGeometry`.
  struct ModelCardGeometry: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let cross = Self("cross")
    public static let box = Self("box")
    public static let fromTexture = Self("fromTexture")

    public static let allCases: [Self] = [.cross, .box, .fromTexture]
  }

  /// The values the schema allows for `model:cardVisibility`.
  struct ModelCardVisibility: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let full = Self("full")
    public static let simple = Self("simple")
    public static let inherited = Self("inherited")

    public static let allCases: [Self] = [.full, .simple, .inherited]
  }
}

private enum UsdGeomModelAPIKeys
{
  static let model_drawMode = Usd.UniformProperty<UsdGeom.ModelAPI.ModelDrawMode>("model:drawMode", .token, .inherited)
  static let model_applyDrawMode = Usd.UniformProperty<Bool>("model:applyDrawMode", .bool, false)
  static let model_drawModeColor = Usd.UniformProperty<Gf.Vec3f>("model:drawModeColor", .float3, Gf.Vec3f(0.18, 0.18, 0.18))
  static let model_cardGeometry = Usd.UniformProperty<UsdGeom.ModelAPI.ModelCardGeometry>("model:cardGeometry", .token, .cross)
  static let model_cardVisibility = Usd.UniformProperty<UsdGeom.ModelAPI.ModelCardVisibility>("model:cardVisibility", .token, .inherited)
  static let model_cardTextureXPos = Usd.Property<Sdf.AssetPath?>("model:cardTextureXPos", .asset, nil)
  static let model_cardTextureYPos = Usd.Property<Sdf.AssetPath?>("model:cardTextureYPos", .asset, nil)
  static let model_cardTextureZPos = Usd.Property<Sdf.AssetPath?>("model:cardTextureZPos", .asset, nil)
  static let model_cardTextureXNeg = Usd.Property<Sdf.AssetPath?>("model:cardTextureXNeg", .asset, nil)
  static let model_cardTextureYNeg = Usd.Property<Sdf.AssetPath?>("model:cardTextureYNeg", .asset, nil)
  static let model_cardTextureZNeg = Usd.Property<Sdf.AssetPath?>("model:cardTextureZNeg", .asset, nil)
}

extension UsdGeom.ModelAPI: Usd.SingleApplySchema, Usd.Namespaces.HasModel
{
  public static let schemaType = Tf.Token("GeomModelAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdGeom.ModelAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Model.Keys where Holder == UsdGeom.ModelAPI
{
  /// Alternate imaging mode; applied to this prim or child prims where model:applyDrawMode is true,
  /// or where the prim has kind component and model:applyDrawMode is not authored. See
  /// UsdGeomModelAPI_drawMode for mode descriptions.
  var drawMode: Usd.UniformProperty<UsdGeom.ModelAPI.ModelDrawMode>
  {
    UsdGeomModelAPIKeys.model_drawMode
  }

  /// If true, and the resolved value of model:drawMode is non-default, apply an alternate imaging
  /// mode to this prim. See UsdGeomModelAPI_drawMode.
  var applyDrawMode: Usd.UniformProperty<Bool>
  {
    UsdGeomModelAPIKeys.model_applyDrawMode
  }

  /// The base color of imaging prims inserted for alternate imaging modes. For origin and bounds
  /// modes, this controls line color; for cards mode, this controls the fallback quad color.
  var drawModeColor: Usd.UniformProperty<Gf.Vec3f>
  {
    UsdGeomModelAPIKeys.model_drawModeColor
  }

  /// The geometry to generate for imaging prims inserted for cards imaging mode. See
  /// UsdGeomModelAPI_cardGeometry for geometry descriptions.
  var cardGeometry: Usd.UniformProperty<UsdGeom.ModelAPI.ModelCardGeometry>
  {
    UsdGeomModelAPIKeys.model_cardGeometry
  }

  /// When using the cards imaging mode, determines if cards in the upAxis direction should be
  /// visible.
  var cardVisibility: Usd.UniformProperty<UsdGeom.ModelAPI.ModelCardVisibility>
  {
    UsdGeomModelAPIKeys.model_cardVisibility
  }

  /// In cards imaging mode, the texture applied to the X+ quad. The texture axes (s,t) are mapped to
  /// model-space axes (-y, -z).
  var cardTextureXPos: Usd.Property<Sdf.AssetPath?>
  {
    UsdGeomModelAPIKeys.model_cardTextureXPos
  }

  /// In cards imaging mode, the texture applied to the Y+ quad. The texture axes (s,t) are mapped to
  /// model-space axes (x, -z).
  var cardTextureYPos: Usd.Property<Sdf.AssetPath?>
  {
    UsdGeomModelAPIKeys.model_cardTextureYPos
  }

  /// In cards imaging mode, the texture applied to the Z+ quad. The texture axes (s,t) are mapped to
  /// model-space axes (x, -y).
  var cardTextureZPos: Usd.Property<Sdf.AssetPath?>
  {
    UsdGeomModelAPIKeys.model_cardTextureZPos
  }

  /// In cards imaging mode, the texture applied to the X- quad. The texture axes (s,t) are mapped to
  /// model-space axes (y, -z).
  var cardTextureXNeg: Usd.Property<Sdf.AssetPath?>
  {
    UsdGeomModelAPIKeys.model_cardTextureXNeg
  }

  /// In cards imaging mode, the texture applied to the Y- quad. The texture axes (s,t) are mapped to
  /// model-space axes (-x, -z).
  var cardTextureYNeg: Usd.Property<Sdf.AssetPath?>
  {
    UsdGeomModelAPIKeys.model_cardTextureYNeg
  }

  /// In cards imaging mode, the texture applied to the Z- quad. The texture axes (s,t) are mapped to
  /// model-space axes (-x, -y).
  var cardTextureZNeg: Usd.Property<Sdf.AssetPath?>
  {
    UsdGeomModelAPIKeys.model_cardTextureZNeg
  }
}

/* ----- MotionAPI. ----- */

public typealias UsdGeomMotionAPI = Pixar.UsdGeomMotionAPI

public extension UsdGeom
{
  /// UsdGeomMotionAPI encodes data that can live on any prim that may affect computations involving:
  /// - computed motion for motion blur - sampling for motion blur
  typealias MotionAPI = UsdGeomMotionAPI
}

private enum UsdGeomMotionAPIKeys
{
  static let motion_blurScale = Usd.Property<Float>("motion:blurScale", .float, 1.0)
  static let motion_velocityScale = Usd.Property<Float>("motion:velocityScale", .float, 1.0)
  static let motion_nonlinearSampleCount = Usd.Property<Int32>("motion:nonlinearSampleCount", .int, 3)
}

extension UsdGeom.MotionAPI: Usd.SingleApplySchema, Usd.Namespaces.HasMotion
{
  public static let schemaType = Tf.Token("MotionAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdGeom.MotionAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Motion.Keys where Holder == UsdGeom.MotionAPI
{
  /// BlurScale is an __inherited__ float attribute that stipulates the rendered motion blur (as
  /// typically specified via UsdGeomCamera's _shutter:open_ and _shutter:close_ properties) should be
  /// scaled for __all objects__ at and beneath the prim in namespace on which the _motion:blurScale_
  /// value is specified.
  var blurScale: Usd.Property<Float>
  {
    UsdGeomMotionAPIKeys.motion_blurScale
  }

  var velocityScale: Usd.Property<Float>
  {
    UsdGeomMotionAPIKeys.motion_velocityScale
  }

  /// Determines the number of position or transformation samples created when motion is described by
  /// attributes contributing non-linear terms.
  var nonlinearSampleCount: Usd.Property<Int32>
  {
    UsdGeomMotionAPIKeys.motion_nonlinearSampleCount
  }
}

/* ----- XformCommonAPI. ----- */

public typealias UsdGeomXformCommonAPI = Pixar.UsdGeomXformCommonAPI

public extension UsdGeom
{
  /// This class provides API for authoring and retrieving a standard set of component transformations
  /// which include a scale, a rotation, a scale-rotate pivot and a translation. The goal of the API
  /// is to enhance component-wise interchange. It achieves this by limiting the set of allowed basic
  /// ops and by specifying the order in which they are applied. In addition to the basic set of ops,
  /// the 'resetXformStack' bit can also be set to indicate whether the underlying xformable resets
  /// the parent transformation (i.e. does not inherit it's parent's transformation).
  typealias XformCommonAPI = UsdGeomXformCommonAPI
}

extension UsdGeom.XformCommonAPI: Usd.APISchema
{
  public static let schemaType = Tf.Token("XformCommonAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- HermiteCurves. ----- */

public typealias UsdGeomHermiteCurves = Pixar.UsdGeomHermiteCurves

public extension UsdGeom
{
  /// This schema specifies a cubic hermite interpolated curve batch as sometimes used for defining
  /// guides for animation. While hermite curves can be useful because they interpolate through their
  /// control points, they are not well supported by high-end renderers for imaging. Therefore, while
  /// we include this schema for interchange, we strongly recommend the use of UsdGeomBasisCurves as
  /// the representation of curves intended to be rendered (ie. hair or grass). Hermite curves can be
  /// converted to a Bezier representation (though not from Bezier back to Hermite in general).
  typealias HermiteCurves = UsdGeomHermiteCurves
}

private enum UsdGeomHermiteCurvesKeys
{
  static let tangents = Usd.Property<Vt.Vec3fArray>("tangents", .vector3fArray, [])
}

extension UsdGeom.HermiteCurves: UsdGeom.CurvesSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("HermiteCurves")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.HermiteCurves
{
  /// Defines the outgoing trajectory tangent for each point. Tangents should be the same size as the
  /// points attribute.
  var tangents: Usd.Property<Vt.Vec3fArray>
  {
    UsdGeomHermiteCurvesKeys.tangents
  }
}

/* ----- BackPlateAPI. ----- */

public typealias UsdGeomBackPlateAPI = Pixar.UsdGeomBackPlateAPI

public extension UsdGeom
{
  /// This schema specifies a back plate i.e. a camera-constrained but not always camera-facing
  /// texture card, that exists in scene space. Multiple back plates can be applied to a single camera
  /// and each plate can independently specify its own overall visibility, as well as its own opacity
  /// and depth varying over the plate.
  typealias BackPlateAPI = UsdGeomBackPlateAPI
}

public extension UsdGeom.BackPlateAPI
{
  /// The values the schema allows for `backPlate:__INSTANCE_NAME__:plateVisibility`.
  struct PlateVisibility: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let all = Self("all")
    public static let solo = Self("solo")
    public static let mute = Self("mute")

    public static let allCases: [Self] = [.all, .solo, .mute]
  }
}

private enum UsdGeomBackPlateAPIKeys
{
  static let scale_tweak = Usd.Property<Gf.Vec2f>("backPlate:__INSTANCE_NAME__:scale:tweak", .float2, Gf.Vec2f(1.0, 1.0))
  static let rotateXYZ_tweak = Usd.Property<Gf.Vec3f>("backPlate:__INSTANCE_NAME__:rotateXYZ:tweak", .float3, Gf.Vec3f(0.0, 0.0, 0.0))
  static let translate_tweak = Usd.Property<Gf.Vec3f>("backPlate:__INSTANCE_NAME__:translate:tweak", .float3, Gf.Vec3f(0.0, 0.0, 0.0))
  static let image = Usd.Property<Sdf.AssetPath>("backPlate:__INSTANCE_NAME__:image", .asset, Sdf.AssetPath(""))
  static let alpha_image = Usd.Property<Sdf.AssetPath>("backPlate:__INSTANCE_NAME__:alpha:image", .asset, Sdf.AssetPath(""))
  static let depth_image = Usd.Property<Sdf.AssetPath>("backPlate:__INSTANCE_NAME__:depth:image", .asset, Sdf.AssetPath(""))
  static let depth_minOffset = Usd.Property<Float>("backPlate:__INSTANCE_NAME__:depth:minOffset", .float, 0.0)
  static let depth_normalizingFactor = Usd.Property<Float>("backPlate:__INSTANCE_NAME__:depth:normalizingFactor", .float, 1.0)
  static let depth_cameraSpaceOffset = Usd.Property<Float>("backPlate:__INSTANCE_NAME__:depth:cameraSpaceOffset", .float, 0.0)
  static let luma_slope = Usd.Property<Gf.Vec3f>("backPlate:__INSTANCE_NAME__:luma:slope", .float3, Gf.Vec3f(1.0, 1.0, 1.0))
  static let luma_offset = Usd.Property<Gf.Vec3f>("backPlate:__INSTANCE_NAME__:luma:offset", .float3, Gf.Vec3f(0.0, 0.0, 0.0))
  static let luma_power = Usd.Property<Gf.Vec3f>("backPlate:__INSTANCE_NAME__:luma:power", .float3, Gf.Vec3f(1.0, 1.0, 1.0))
  static let plateVisibility = Usd.Property<UsdGeom.BackPlateAPI.PlateVisibility>("backPlate:__INSTANCE_NAME__:plateVisibility", .token, .solo)
}

extension UsdGeom.BackPlateAPI: Usd.MultipleApplySchema, Usd.Namespaces.HasAlpha, Usd.Namespaces.HasDepth, Usd.Namespaces.HasLuma, Usd.Namespaces.HasRotateXYZ, Usd.Namespaces.HasScale, Usd.Namespaces.HasTranslate
{
  public static let schemaType = Tf.Token("BackPlateAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdGeom.BackPlateAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// Asset path to the file containing a texture or sequence of textures. Currently, each asset must
  /// be a simple texture, not more general media such as movie files. The images by default will be
  /// centered on the back plate. If an invalid image is provided, then the plate will default to
  /// black.
  var image: Usd.Property<Sdf.AssetPath>
  {
    UsdGeomBackPlateAPIKeys.image
  }

  /// Toggles the visibility of the back plate to all cameras, only the owning camera, or no cameras.
  var plateVisibility: Usd.Property<UsdGeom.BackPlateAPI.PlateVisibility>
  {
    UsdGeomBackPlateAPIKeys.plateVisibility
  }
}

public extension Usd.Properties.Alpha.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// Asset path to channel representing the opacity of the back plate. If a single-channel texture is
  /// fed into this property, the alpha values will be set to that channel. If a two-channel texture
  /// is fed into this property, the alpha values will be set to the second channel. If a four-channel
  /// texture is fed into this property, then the fourth channel will be considered the alpha channel.
  /// If any other n-channel texture is fed into image then it will be ignored and the alpha will
  /// default to 1.0.
  var image: Usd.Property<Sdf.AssetPath>
  {
    UsdGeomBackPlateAPIKeys.alpha_image
  }
}

public extension Usd.Properties.Depth.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// File path to a single-channel texture that describes the depth associated with the image if one
  /// exists. If not then the back plate will have uniform depth. The depth channel should be linear,
  /// and the final depth value is a float computed as `computedDepth = (textureValue - minOffset) *
  /// normalizingFactor + cameraSpaceOffset`, where the offsets can be set by the user. The depth
  /// channel is not a hardware generated z buffer as these have unknown format and are not generally
  /// readable outside of the GPU.
  var image: Usd.Property<Sdf.AssetPath>
  {
    UsdGeomBackPlateAPIKeys.depth_image
  }

  /// Offset to shift the depth values if minimum value of current range is not set at 0 if needed.
  var minOffset: Usd.Property<Float>
  {
    UsdGeomBackPlateAPIKeys.depth_minOffset
  }

  /// Value to scale the texture depth value if needed.
  var normalizingFactor: Usd.Property<Float>
  {
    UsdGeomBackPlateAPIKeys.depth_normalizingFactor
  }

  /// Offset to shift the depth into camera space if needed.
  var cameraSpaceOffset: Usd.Property<Float>
  {
    UsdGeomBackPlateAPIKeys.depth_cameraSpaceOffset
  }
}

public extension Usd.Properties.Luma.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// Scales the per-channel upper bound of the normalized signal , analogous to per-channel exposure
  /// or slope. In older literature this property is often referred to as gain. It is applied in the
  /// order of `output = (input*slope+offset)^(power)`.
  var slope: Usd.Property<Gf.Vec3f>
  {
    UsdGeomBackPlateAPIKeys.luma_slope
  }

  /// Raises or lowers the signal floor (black level) of the normalized value. In older literature
  /// this property is often referred to as lift. It is applied in the order of `output =
  /// (input*slope+offset)^(power)`.
  var offset: Usd.Property<Gf.Vec3f>
  {
    UsdGeomBackPlateAPIKeys.luma_offset
  }

  /// Per-channel power applied to the normalized RGB signal. In older literature this property is
  /// often referred to as gamma. It is applied in the order of `output =
  /// (input*slope+offset)^(power)`.
  var power: Usd.Property<Gf.Vec3f>
  {
    UsdGeomBackPlateAPIKeys.luma_power
  }
}

public extension Usd.Properties.RotateXYZ.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// The (X,Y,Z) rotation of the plate about its center in degrees. The rotation order is XYZ.
  var tweak: Usd.Property<Gf.Vec3f>
  {
    UsdGeomBackPlateAPIKeys.rotateXYZ_tweak
  }
}

public extension Usd.Properties.Scale.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// The (X,Y) scale of the plate about its center. The back plate's default dimensions will be
  /// determined by its focus distance and the size of the camera frustum.
  var tweak: Usd.Property<Gf.Vec2f>
  {
    UsdGeomBackPlateAPIKeys.scale_tweak
  }
}

public extension Usd.Properties.Translate.Keys where Holder == UsdGeom.BackPlateAPI
{
  /// The (X,Y,Z) translation of the plate about its center after it has been translated by the focus
  /// distance and scaled accordingly.
  var tweak: Usd.Property<Gf.Vec3f>
  {
    UsdGeomBackPlateAPIKeys.translate_tweak
  }
}
