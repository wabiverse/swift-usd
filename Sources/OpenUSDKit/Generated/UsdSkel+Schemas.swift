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

#if canImport(UsdSkel)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdSkel
  import Vt
#else
  import OpenUSD
#endif

/* ----- SkelRoot. ----- */

public typealias UsdSkelRoot = Pixar.UsdSkelRoot

public extension UsdSkel
{
  /// Boundable prim type used to identify a scope beneath which skeletally-posed primitives are
  /// defined.
  typealias Root = UsdSkelRoot
}

extension UsdSkel.Root: UsdGeom.BoundableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("SkelRoot")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- Skeleton. ----- */

public typealias UsdSkelSkeleton = Pixar.UsdSkelSkeleton

public extension UsdSkel
{
  /// Describes a skeleton.
  typealias Skeleton = UsdSkelSkeleton
}

private enum UsdSkelSkeletonKeys
{
  static let joints = Usd.UniformProperty<Vt.TokenArray?>("joints", .tokenArray, nil)
  static let jointNames = Usd.UniformProperty<Vt.TokenArray?>("jointNames", .tokenArray, nil)
  static let bindTransforms = Usd.UniformProperty<Vt.Matrix4dArray?>("bindTransforms", .matrix4dArray, nil)
  static let restTransforms = Usd.UniformProperty<Vt.Matrix4dArray?>("restTransforms", .matrix4dArray, nil)
}

extension UsdSkel.Skeleton: UsdGeom.BoundableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Skeleton")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdSkel.Skeleton
{
  /// An array of path tokens identifying the set of joints that make up the skeleton, and their
  /// order. Each token in the array must be valid when parsed as an SdfPath. The parent-child
  /// relationships of the corresponding paths determine the parent-child relationships of each joint.
  /// It is not required that the name at the end of each path be unique, but rather only that the
  /// paths themselves be unique.
  var joints: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdSkelSkeletonKeys.joints
  }

  /// If authored, provides a unique name per joint. This may be optionally set to provide better
  /// names when translating to DCC apps that require unique joint names.
  var jointNames: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdSkelSkeletonKeys.jointNames
  }

  /// Specifies the bind-pose transforms of each joint in **world space**, in the ordering imposed by
  /// *joints*.
  var bindTransforms: Usd.UniformProperty<Vt.Matrix4dArray?>
  {
    UsdSkelSkeletonKeys.bindTransforms
  }

  /// Specifies the rest-pose transforms of each joint in **local space**, in the ordering imposed by
  /// *joints*. This provides fallback values for joint transforms when a Skeleton either has no bound
  /// animation source, or when that animation source only contains animation for a subset of a
  /// Skeleton's joints.
  var restTransforms: Usd.UniformProperty<Vt.Matrix4dArray?>
  {
    UsdSkelSkeletonKeys.restTransforms
  }
}

/* ----- SkelAnimation. ----- */

public typealias UsdSkelAnimation = Pixar.UsdSkelAnimation

public extension UsdSkel
{
  /// Describes a skel animation, where joint animation is stored in a vectorized form.
  typealias Animation = UsdSkelAnimation
}

private enum UsdSkelAnimationKeys
{
  static let joints = Usd.UniformProperty<Vt.TokenArray?>("joints", .tokenArray, nil)
  static let translations = Usd.Property<Vt.Vec3fArray?>("translations", .float3Array, nil)
  static let rotations = Usd.Property<Vt.QuatfArray?>("rotations", .quatfArray, nil)
  static let scales = Usd.Property<Vt.Vec3hArray?>("scales", .half3Array, nil)
  static let blendShapes = Usd.UniformProperty<Vt.TokenArray?>("blendShapes", .tokenArray, nil)
  static let blendShapeWeights = Usd.Property<Vt.FloatArray?>("blendShapeWeights", .floatArray, nil)
}

extension UsdSkel.Animation: Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("SkelAnimation")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdSkel.Animation
{
  /// Array of tokens identifying which joints this animation's data applies to. The tokens for joints
  /// correspond to the tokens of Skeleton primitives. The order of the joints as listed here may vary
  /// from the order of joints on the Skeleton itself.
  var joints: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdSkelAnimationKeys.joints
  }

  /// Joint-local translations of all affected joints. Array length should match the size of the
  /// *joints* attribute.
  var translations: Usd.Property<Vt.Vec3fArray?>
  {
    UsdSkelAnimationKeys.translations
  }

  /// Joint-local unit quaternion rotations of all affected joints, in 32-bit precision. Array length
  /// should match the size of the *joints* attribute.
  var rotations: Usd.Property<Vt.QuatfArray?>
  {
    UsdSkelAnimationKeys.rotations
  }

  /// Joint-local scales of all affected joints, in 16 bit precision. Array length should match the
  /// size of the *joints* attribute.
  var scales: Usd.Property<Vt.Vec3hArray?>
  {
    UsdSkelAnimationKeys.scales
  }

  /// Array of tokens identifying which blend shapes this animation's data applies to. The tokens for
  /// blendShapes correspond to the tokens set in the *skel:blendShapes* binding property of the
  /// UsdSkelBindingAPI. Note that blendShapes does not accept time-sampled values.
  var blendShapes: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdSkelAnimationKeys.blendShapes
  }

  /// Array of weight values for each blend shape. Each weight value is associated with the
  /// corresponding blend shape identified within the *blendShapes* token array, and therefore must
  /// have the same length as *blendShapes.
  var blendShapeWeights: Usd.Property<Vt.FloatArray?>
  {
    UsdSkelAnimationKeys.blendShapeWeights
  }
}

/* ----- SkelBindingAPI. ----- */

public typealias UsdSkelBindingAPI = Pixar.UsdSkelBindingAPI

public extension UsdSkel
{
  /// Provides API for authoring and extracting all the skinning-related data that lives in the
  /// "geometry hierarchy" of prims and models that want to be skeletally deformed.
  typealias BindingAPI = UsdSkelBindingAPI
}

public extension UsdSkel.BindingAPI
{
  /// The values the schema allows for `primvars:skel:skinningMethod`.
  struct SkinningMethod: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let classicLinear = Self("classicLinear")
    public static let dualQuaternion = Self("dualQuaternion")

    public static let allCases: [Self] = [.classicLinear, .dualQuaternion]
  }
}

private enum UsdSkelBindingAPIKeys
{
  static let skel_animationSource = Usd.RelationshipKey(name: "skel:animationSource")
  static let skel_skeleton = Usd.RelationshipKey(name: "skel:skeleton")
  static let primvars_skel_skinningMethod = Usd.UniformProperty<UsdSkel.BindingAPI.SkinningMethod>("primvars:skel:skinningMethod", .token, .classicLinear)
  static let primvars_skel_geomBindTransform = Usd.Property<Gf.Matrix4d?>("primvars:skel:geomBindTransform", .matrix4d, nil)
  static let skel_joints = Usd.UniformProperty<Vt.TokenArray?>("skel:joints", .tokenArray, nil)
  static let primvars_skel_jointIndices = Usd.Property<Vt.IntArray?>("primvars:skel:jointIndices", .intArray, nil)
  static let primvars_skel_jointWeights = Usd.Property<Vt.FloatArray?>("primvars:skel:jointWeights", .floatArray, nil)
  static let skel_blendShapes = Usd.UniformProperty<Vt.TokenArray?>("skel:blendShapes", .tokenArray, nil)
  static let skel_blendShapeTargets = Usd.RelationshipKey(name: "skel:blendShapeTargets")
}

extension UsdSkel.BindingAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPrimvarsSkel, Usd.Namespaces.HasSkel
{
  public static let schemaType = Tf.Token("SkelBindingAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdSkel.BindingAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Primvars.Skel.Keys where Holder == UsdSkel.BindingAPI
{
  /// The skinningMethod specifies the skinning method for the prim.
  var skinningMethod: Usd.UniformProperty<UsdSkel.BindingAPI.SkinningMethod>
  {
    UsdSkelBindingAPIKeys.primvars_skel_skinningMethod
  }

  /// Encodes the bind-time world space transforms of the prim. If the transform is identical for a
  /// group of gprims that share a common ancestor, the transform may be authored on the ancestor, to
  /// "inherit" down to all the leaf gprims. If this transform is unset, an identity transform is used
  /// instead.
  var geomBindTransform: Usd.Property<Gf.Matrix4d?>
  {
    UsdSkelBindingAPIKeys.primvars_skel_geomBindTransform
  }

  /// Indices into the *joints* attribute of the closest (in namespace) bound Skeleton that affect
  /// each point of a PointBased gprim. The primvar can have either *constant* or *vertex*
  /// interpolation. This primvar's *elementSize* will determine how many joint influences apply to
  /// each point. Indices must point be valid. Null influences should be defined by setting values in
  /// jointWeights to zero. See UsdGeomPrimvar for more information on interpolation and elementSize.
  var jointIndices: Usd.Property<Vt.IntArray?>
  {
    UsdSkelBindingAPIKeys.primvars_skel_jointIndices
  }

  /// Weights for the joints that affect each point of a PointBased gprim. The primvar can have either
  /// *constant* or *vertex* interpolation. This primvar's *elementSize* will determine how many
  /// joints influences apply to each point. The length, interpolation, and elementSize of
  /// *jointWeights* must match that of *jointIndices*. See UsdGeomPrimvar for more information on
  /// interpolation and elementSize.
  var jointWeights: Usd.Property<Vt.FloatArray?>
  {
    UsdSkelBindingAPIKeys.primvars_skel_jointWeights
  }
}

public extension Usd.Properties.Skel.Keys where Holder == UsdSkel.BindingAPI
{
  /// Animation source to be bound to Skeleton primitives at or beneath the location at which this
  /// property is defined.
  var animationSource: Usd.RelationshipKey
  {
    UsdSkelBindingAPIKeys.skel_animationSource
  }

  /// Skeleton to be bound to this prim and its descendents that possess a mapping and weighting to
  /// the joints of the identified Skeleton.
  var skeleton: Usd.RelationshipKey
  {
    UsdSkelBindingAPIKeys.skel_skeleton
  }

  /// An (optional) array of tokens defining the list of joints to which jointIndices apply. If not
  /// defined, jointIndices applies to the ordered list of joints defined in the bound Skeleton's
  /// *joints* attribute. If undefined on a primitive, the primitive inherits the value of the nearest
  /// ancestor prim, if any.
  var joints: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdSkelBindingAPIKeys.skel_joints
  }

  /// An array of tokens defining the order onto which blend shape weights from an animation source
  /// map onto the *skel:blendShapeTargets* rel of a binding site. If authored, the number of elements
  /// must be equal to the number of targets in the _blendShapeTargets_ rel. This property is not
  /// inherited hierarchically, and is expected to be authored directly on the skinnable primitive to
  /// which the blend shapes apply.
  var blendShapes: Usd.UniformProperty<Vt.TokenArray?>
  {
    UsdSkelBindingAPIKeys.skel_blendShapes
  }

  /// Ordered list of all target blend shapes. This property is not inherited hierarchically, and is
  /// expected to be authored directly on the skinnable primitive to which the the blend shapes apply.
  var blendShapeTargets: Usd.RelationshipKey
  {
    UsdSkelBindingAPIKeys.skel_blendShapeTargets
  }
}

/* ----- BlendShape. ----- */

public typealias UsdSkelBlendShape = Pixar.UsdSkelBlendShape

public extension UsdSkel
{
  /// Describes a target blend shape, possibly containing inbetween shapes.
  typealias BlendShape = UsdSkelBlendShape
}

private enum UsdSkelBlendShapeKeys
{
  static let offsets = Usd.UniformProperty<Vt.Vec3fArray?>("offsets", .vector3fArray, nil)
  static let normalOffsets = Usd.UniformProperty<Vt.Vec3fArray?>("normalOffsets", .vector3fArray, nil)
  static let pointIndices = Usd.UniformProperty<Vt.IntArray?>("pointIndices", .intArray, nil)
}

extension UsdSkel.BlendShape: Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("BlendShape")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdSkel.BlendShape
{
  /// **Required property**. Position offsets which, when added to the base pose, provides the target
  /// shape.
  var offsets: Usd.UniformProperty<Vt.Vec3fArray?>
  {
    UsdSkelBlendShapeKeys.offsets
  }

  /// **Required property**. Normal offsets which, when added to the base pose, provides the normals
  /// of the target shape.
  var normalOffsets: Usd.UniformProperty<Vt.Vec3fArray?>
  {
    UsdSkelBlendShapeKeys.normalOffsets
  }

  /// **Optional property**. Indices into the original mesh that correspond to the values in *offsets*
  /// and of any inbetween shapes. If authored, the number of elements must be equal to the number of
  /// elements in the *offsets* array.
  var pointIndices: Usd.UniformProperty<Vt.IntArray?>
  {
    UsdSkelBlendShapeKeys.pointIndices
  }
}
