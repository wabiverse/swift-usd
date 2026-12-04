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

#if canImport(UsdVol)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdVol
  import Vt
#else
  import OpenUSD
#endif

/* ----- Volume. ----- */

public typealias UsdVolVolume = Pixar.UsdVolVolume

public extension UsdVol
{
  /// A renderable volume primitive. A volume is made up of any number of FieldBase primitives bound
  /// together in this volume. Each FieldBase primitive is specified as a relationship with a
  /// namespace prefix of "field".
  typealias Volume = UsdVolVolume
}

extension UsdVol.Volume: UsdGeom.GprimSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Volume")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- VolumeFieldBase. ----- */

public typealias UsdVolVolumeFieldBase = Pixar.UsdVolVolumeFieldBase

public extension UsdVol
{
  /// Base class for volume field primitives.
  typealias VolumeFieldBase = UsdVolVolumeFieldBase

  /// What ``VolumeFieldBase`` shares with the schemas that build on it.
  protocol VolumeFieldBaseSchema: UsdGeom.XformableSchema
  {}
}

extension UsdVol.VolumeFieldBase: UsdVol.VolumeFieldBaseSchema
{
  public static let schemaType = Tf.Token("VolumeFieldBase")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- FieldBase. ----- */

public typealias UsdVolFieldBase = Pixar.UsdVolFieldBase

public extension UsdVol
{
  /// This schema will be removed in a future release. References to this schema should be updated to
  /// refer to VolumeFieldBase.
  typealias FieldBase = UsdVolFieldBase

  /// What ``FieldBase`` shares with the schemas that build on it.
  protocol FieldBaseSchema: UsdVol.VolumeFieldBaseSchema
  {}
}

extension UsdVol.FieldBase: UsdVol.FieldBaseSchema
{
  public static let schemaType = Tf.Token("FieldBase")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- VolumeFieldAsset. ----- */

public typealias UsdVolVolumeFieldAsset = Pixar.UsdVolVolumeFieldAsset

public extension UsdVol
{
  /// Base class for volume field primitives defined by an external file.
  typealias VolumeFieldAsset = UsdVolVolumeFieldAsset

  /// What ``VolumeFieldAsset`` shares with the schemas that build on it.
  protocol VolumeFieldAssetSchema: UsdVol.FieldBaseSchema
  {}
}

public extension UsdVol.VolumeFieldAsset
{
  /// The values the schema allows for `vectorDataRoleHint`.
  struct VectorDataRoleHint: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let `none` = Self("None")
    public static let point = Self("Point")
    public static let normal = Self("Normal")
    public static let vector = Self("Vector")
    public static let color = Self("Color")

    public static let allCases: [Self] = [.none, .point, .normal, .vector, .color]
  }
}

private enum UsdVolVolumeFieldAssetKeys
{
  static let filePath = Usd.Property<Sdf.AssetPath?>("filePath", .asset, nil)
  static let fieldName = Usd.Property<Tf.Token?>("fieldName", .token, nil)
  static let fieldIndex = Usd.Property<Int32?>("fieldIndex", .int, nil)
  static let fieldDataType = Usd.Property<Tf.Token?>("fieldDataType", .token, nil)
  static let vectorDataRoleHint = Usd.Property<UsdVol.VolumeFieldAsset.VectorDataRoleHint>("vectorDataRoleHint", .token, .none)
}

extension UsdVol.VolumeFieldAsset: UsdVol.VolumeFieldAssetSchema
{
  public static let schemaType = Tf.Token("VolumeFieldAsset")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdVol.VolumeFieldAssetSchema
{
  /// An asset path attribute that points to a file on disk. For each supported file format, a
  /// separate FieldAsset subclass is required.
  var filePath: Usd.Property<Sdf.AssetPath?>
  {
    UsdVolVolumeFieldAssetKeys.filePath
  }

  /// Name of an individual field within the file specified by the filePath attribute.
  var fieldName: Usd.Property<Tf.Token?>
  {
    UsdVolVolumeFieldAssetKeys.fieldName
  }

  /// A file can contain multiple fields with the same name. This optional attribute is an index used
  /// to disambiguate between these multiple fields with the same name.
  var fieldIndex: Usd.Property<Int32?>
  {
    UsdVolVolumeFieldAssetKeys.fieldIndex
  }

  /// Token which is used to indicate the data type of an individual field. Authors use this to tell
  /// consumers more about the field without opening the file on disk. The list of allowed tokens is
  /// specified with the specific asset type. A missing value is considered an error.
  var fieldDataType: Usd.Property<Tf.Token?>
  {
    UsdVolVolumeFieldAssetKeys.fieldDataType
  }

  /// Optional token which is used to indicate the role of a vector valued field. This can drive the
  /// data type in which fields are made available in a renderer or whether the vector values are to
  /// be transformed.
  var vectorDataRoleHint: Usd.Property<UsdVol.VolumeFieldAsset.VectorDataRoleHint>
  {
    UsdVolVolumeFieldAssetKeys.vectorDataRoleHint
  }
}

/* ----- FieldAsset. ----- */

public typealias UsdVolFieldAsset = Pixar.UsdVolFieldAsset

public extension UsdVol
{
  /// This schema will be removed in a future release. References to this schema should be updated to
  /// refer to VolumeFieldAsset.
  typealias FieldAsset = UsdVolFieldAsset

  /// What ``FieldAsset`` shares with the schemas that build on it.
  protocol FieldAssetSchema: UsdVol.VolumeFieldAssetSchema
  {}
}

extension UsdVol.FieldAsset: UsdVol.FieldAssetSchema
{
  public static let schemaType = Tf.Token("FieldAsset")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- Field3DAsset. ----- */

public typealias UsdVolField3DAsset = Pixar.UsdVolField3DAsset

public extension UsdVol
{
  /// Field3D field primitive. The FieldAsset filePath attribute must specify a file in the Field3D
  /// format on disk.
  typealias Field3DAsset = UsdVolField3DAsset
}

private enum UsdVolField3DAssetKeys
{
  static let fieldPurpose = Usd.Property<Tf.Token?>("fieldPurpose", .token, nil)
}

extension UsdVol.Field3DAsset: UsdVol.FieldAssetSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Field3DAsset")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdVol.Field3DAsset
{
  /// Optional token which can be used to indicate the purpose or grouping of an individual field.
  /// Clients which consume Field3D files should treat this as the Field3D field name.
  var fieldPurpose: Usd.Property<Tf.Token?>
  {
    UsdVolField3DAssetKeys.fieldPurpose
  }
}

/* ----- OpenVDBAsset. ----- */

public typealias UsdVolOpenVDBAsset = Pixar.UsdVolOpenVDBAsset

public extension UsdVol
{
  /// OpenVDB field primitive. The FieldAsset filePath attribute must specify a file in the OpenVDB
  /// format on disk.
  typealias OpenVDBAsset = UsdVolOpenVDBAsset
}

public extension UsdVol.OpenVDBAsset
{
  /// The values the schema allows for `fieldClass`.
  struct FieldClass: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let levelSet = Self("levelSet")
    public static let fogVolume = Self("fogVolume")
    public static let staggered = Self("staggered")
    public static let unknown = Self("unknown")

    public static let allCases: [Self] = [.levelSet, .fogVolume, .staggered, .unknown]
  }
}

private enum UsdVolOpenVDBAssetKeys
{
  static let fieldClass = Usd.Property<UsdVol.OpenVDBAsset.FieldClass?>("fieldClass", .token, nil)
}

extension UsdVol.OpenVDBAsset: UsdVol.FieldAssetSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("OpenVDBAsset")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdVol.OpenVDBAsset
{
  /// Optional token which can be used to indicate the class of an individual grid. This is a mapping
  /// to openvdb::GridClass where the values are GRID_LEVEL_SET, GRID_FOG_VOLUME, GRID_STAGGERED, and
  /// GRID_UNKNOWN.
  var fieldClass: Usd.Property<UsdVol.OpenVDBAsset.FieldClass?>
  {
    UsdVolOpenVDBAssetKeys.fieldClass
  }
}

/* ----- ParticleField. ----- */

public typealias UsdVolParticleField = Pixar.UsdVolParticleField

public extension UsdVol
{
  /// A ParticleField prim is used as a base to describe different types of concrete ParticleField
  /// implementations, such as, but not limited to, 3D Gaussian Splats.
  typealias ParticleField = UsdVolParticleField

  /// What ``ParticleField`` shares with the schemas that build on it.
  protocol ParticleFieldSchema: UsdGeom.GprimSchema
  {}
}

extension UsdVol.ParticleField: UsdVol.ParticleFieldSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("ParticleField")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- ParticleFieldPositionBaseAPI. ----- */

public typealias UsdVolParticleFieldPositionBaseAPI = Pixar.UsdVolParticleFieldPositionBaseAPI

public extension UsdVol
{
  /// Defines a base-class type applied schema that all applied schema that provide the ParticleField
  /// position data will automatically apply. The purpose of this base class is to allow validation to
  /// enforce that an applied schema that defines position is always present for a ParticleField.
  typealias ParticleFieldPositionBaseAPI = UsdVolParticleFieldPositionBaseAPI

  /// What ``ParticleFieldPositionBaseAPI`` shares with the schemas that build on it.
  protocol ParticleFieldPositionBaseAPISchema: Usd.Schema
  {}
}

extension UsdVol.ParticleFieldPositionBaseAPI: UsdVol.ParticleFieldPositionBaseAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldPositionBaseAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldPositionBaseAPI
  {
    Apply(prim)
  }
}

/* ----- ParticleFieldPositionAttributeAPI. ----- */

public typealias UsdVolParticleFieldPositionAttributeAPI = Pixar.UsdVolParticleFieldPositionAttributeAPI

public extension UsdVol
{
  /// A ParticleField related applied schema that provides a position attribute to define the
  /// locations of the particles.
  typealias ParticleFieldPositionAttributeAPI = UsdVolParticleFieldPositionAttributeAPI

  /// What ``ParticleFieldPositionAttributeAPI`` shares with the schemas that build on it.
  protocol ParticleFieldPositionAttributeAPISchema: Usd.Schema, UsdVol.ParticleFieldPositionBaseAPISchema
  {}
}

private enum UsdVolParticleFieldPositionAttributeAPIKeys
{
  static let positions = Usd.Property<Vt.Vec3fArray?>("positions", .point3fArray, nil)
  static let positionsh = Usd.Property<Vt.Vec3hArray?>("positionsh", .point3hArray, nil)
}

extension UsdVol.ParticleFieldPositionAttributeAPI: UsdVol.ParticleFieldPositionAttributeAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldPositionAttributeAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldPositionAttributeAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder: UsdVol.ParticleFieldPositionAttributeAPISchema
{
  /// Defines the position for each particle in local space.
  var positions: Usd.Property<Vt.Vec3fArray?>
  {
    UsdVolParticleFieldPositionAttributeAPIKeys.positions
  }

  /// Defines the position for each particle in local space. If the float precision attribute is
  /// defined it should be preferred.
  var positionsh: Usd.Property<Vt.Vec3hArray?>
  {
    UsdVolParticleFieldPositionAttributeAPIKeys.positionsh
  }
}

/* ----- ParticleFieldOrientationAttributeAPI. ----- */

public typealias UsdVolParticleFieldOrientationAttributeAPI = Pixar.UsdVolParticleFieldOrientationAttributeAPI

public extension UsdVol
{
  /// A ParticleField related applied schema that provides an orientations attribute to define the
  /// orientation of the particles.
  typealias ParticleFieldOrientationAttributeAPI = UsdVolParticleFieldOrientationAttributeAPI

  /// What ``ParticleFieldOrientationAttributeAPI`` shares with the schemas that build on it.
  protocol ParticleFieldOrientationAttributeAPISchema: Usd.Schema
  {}
}

private enum UsdVolParticleFieldOrientationAttributeAPIKeys
{
  static let orientations = Usd.Property<Vt.QuatfArray?>("orientations", .quatfArray, nil)
  static let orientationsh = Usd.Property<Vt.QuathArray?>("orientationsh", .quathArray, nil)
}

extension UsdVol.ParticleFieldOrientationAttributeAPI: UsdVol.ParticleFieldOrientationAttributeAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldOrientationAttributeAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldOrientationAttributeAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder: UsdVol.ParticleFieldOrientationAttributeAPISchema
{
  /// Quaternion orientation for each particle.
  var orientations: Usd.Property<Vt.QuatfArray?>
  {
    UsdVolParticleFieldOrientationAttributeAPIKeys.orientations
  }

  /// Quaternion orientation for each particle. If the float precision version is defined it should be
  /// preferred.
  var orientationsh: Usd.Property<Vt.QuathArray?>
  {
    UsdVolParticleFieldOrientationAttributeAPIKeys.orientationsh
  }
}

/* ----- ParticleFieldScaleAttributeAPI. ----- */

public typealias UsdVolParticleFieldScaleAttributeAPI = Pixar.UsdVolParticleFieldScaleAttributeAPI

public extension UsdVol
{
  /// A ParticleField related applied schema that provides a scales attribute to define the linear
  /// scale factor applied to the particles.
  typealias ParticleFieldScaleAttributeAPI = UsdVolParticleFieldScaleAttributeAPI

  /// What ``ParticleFieldScaleAttributeAPI`` shares with the schemas that build on it.
  protocol ParticleFieldScaleAttributeAPISchema: Usd.Schema
  {}
}

private enum UsdVolParticleFieldScaleAttributeAPIKeys
{
  static let scales = Usd.Property<Vt.Vec3fArray?>("scales", .float3Array, nil)
  static let scalesh = Usd.Property<Vt.Vec3hArray?>("scalesh", .half3Array, nil)
}

extension UsdVol.ParticleFieldScaleAttributeAPI: UsdVol.ParticleFieldScaleAttributeAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldScaleAttributeAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldScaleAttributeAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder: UsdVol.ParticleFieldScaleAttributeAPISchema
{
  /// Affine linear scale factor applied to the kernel that is instantiated at each particle.
  var scales: Usd.Property<Vt.Vec3fArray?>
  {
    UsdVolParticleFieldScaleAttributeAPIKeys.scales
  }

  /// Affine linear scale factor applied to the kernel that is instantiated at each particle. If the
  /// float precision version is defined it should be preferred.
  var scalesh: Usd.Property<Vt.Vec3hArray?>
  {
    UsdVolParticleFieldScaleAttributeAPIKeys.scalesh
  }
}

/* ----- ParticleFieldOpacityAttributeAPI. ----- */

public typealias UsdVolParticleFieldOpacityAttributeAPI = Pixar.UsdVolParticleFieldOpacityAttributeAPI

public extension UsdVol
{
  /// A ParticleField related applied schema that provides an opacities attribute to define the
  /// opacity of the particles.
  typealias ParticleFieldOpacityAttributeAPI = UsdVolParticleFieldOpacityAttributeAPI

  /// What ``ParticleFieldOpacityAttributeAPI`` shares with the schemas that build on it.
  protocol ParticleFieldOpacityAttributeAPISchema: Usd.Schema
  {}
}

private enum UsdVolParticleFieldOpacityAttributeAPIKeys
{
  static let opacities = Usd.Property<Vt.FloatArray?>("opacities", .floatArray, nil)
  static let opacitiesh = Usd.Property<Vt.HalfArray?>("opacitiesh", .halfArray, nil)
}

extension UsdVol.ParticleFieldOpacityAttributeAPI: UsdVol.ParticleFieldOpacityAttributeAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldOpacityAttributeAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldOpacityAttributeAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder: UsdVol.ParticleFieldOpacityAttributeAPISchema
{
  /// Opacity for each particle.
  var opacities: Usd.Property<Vt.FloatArray?>
  {
    UsdVolParticleFieldOpacityAttributeAPIKeys.opacities
  }

  /// Opacity for each particle. If the float precision version is available it should be preferred.
  var opacitiesh: Usd.Property<Vt.HalfArray?>
  {
    UsdVolParticleFieldOpacityAttributeAPIKeys.opacitiesh
  }
}

/* ----- ParticleFieldKernelBaseAPI. ----- */

public typealias UsdVolParticleFieldKernelBaseAPI = Pixar.UsdVolParticleFieldKernelBaseAPI

public extension UsdVol
{
  /// Defines a base-class type applied schema that all applied schema that provide a ParticleField
  /// kernel will automatically apply. The ParticleField kernel defines the spatial basis function for
  /// each particle. The purpose of this base class is to allow validation to enforce that a kernel
  /// definition is present for a ParticleField
  typealias ParticleFieldKernelBaseAPI = UsdVolParticleFieldKernelBaseAPI

  /// What ``ParticleFieldKernelBaseAPI`` shares with the schemas that build on it.
  protocol ParticleFieldKernelBaseAPISchema: Usd.Schema
  {}
}

extension UsdVol.ParticleFieldKernelBaseAPI: UsdVol.ParticleFieldKernelBaseAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldKernelBaseAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldKernelBaseAPI
  {
    Apply(prim)
  }
}

/* ----- ParticleFieldKernelGaussianEllipsoidAPI. ----- */

public typealias UsdVolParticleFieldKernelGaussianEllipsoidAPI = Pixar.UsdVolParticleFieldKernelGaussianEllipsoidAPI

public extension UsdVol
{
  /// Defines the gaussian ellipsoid kernel for a given ParticleField.
  typealias ParticleFieldKernelGaussianEllipsoidAPI = UsdVolParticleFieldKernelGaussianEllipsoidAPI

  /// What ``ParticleFieldKernelGaussianEllipsoidAPI`` shares with the schemas that build on it.
  protocol ParticleFieldKernelGaussianEllipsoidAPISchema: Usd.Schema, UsdVol.ParticleFieldKernelBaseAPISchema
  {}
}

extension UsdVol.ParticleFieldKernelGaussianEllipsoidAPI: UsdVol.ParticleFieldKernelGaussianEllipsoidAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldKernelGaussianEllipsoidAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldKernelGaussianEllipsoidAPI
  {
    Apply(prim)
  }
}

/* ----- ParticleFieldKernelGaussianSurfletAPI. ----- */

public typealias UsdVolParticleFieldKernelGaussianSurfletAPI = Pixar.UsdVolParticleFieldKernelGaussianSurfletAPI

public extension UsdVol
{
  /// Defines the gaussian surflet kernel for a given ParticleField.
  typealias ParticleFieldKernelGaussianSurfletAPI = UsdVolParticleFieldKernelGaussianSurfletAPI
}

extension UsdVol.ParticleFieldKernelGaussianSurfletAPI: UsdVol.ParticleFieldKernelBaseAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldKernelGaussianSurfletAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldKernelGaussianSurfletAPI
  {
    Apply(prim)
  }
}

/* ----- ParticleFieldKernelConstantSurfletAPI. ----- */

public typealias UsdVolParticleFieldKernelConstantSurfletAPI = Pixar.UsdVolParticleFieldKernelConstantSurfletAPI

public extension UsdVol
{
  /// Defines the constant surflet kernel for a given ParticleField.
  typealias ParticleFieldKernelConstantSurfletAPI = UsdVolParticleFieldKernelConstantSurfletAPI
}

extension UsdVol.ParticleFieldKernelConstantSurfletAPI: UsdVol.ParticleFieldKernelBaseAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldKernelConstantSurfletAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldKernelConstantSurfletAPI
  {
    Apply(prim)
  }
}

/* ----- ParticleFieldRadianceBaseAPI. ----- */

public typealias UsdVolParticleFieldRadianceBaseAPI = Pixar.UsdVolParticleFieldRadianceBaseAPI

public extension UsdVol
{
  /// Defines a base-class type applied schema that all applied schema that provides a ParticleField
  /// radiance definition will automatically apply. The purpose of this base class is to allow
  /// validation to enforce that a radiance definition is present for a ParticleField
  typealias ParticleFieldRadianceBaseAPI = UsdVolParticleFieldRadianceBaseAPI

  /// What ``ParticleFieldRadianceBaseAPI`` shares with the schemas that build on it.
  protocol ParticleFieldRadianceBaseAPISchema: Usd.Schema
  {}
}

extension UsdVol.ParticleFieldRadianceBaseAPI: UsdVol.ParticleFieldRadianceBaseAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldRadianceBaseAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldRadianceBaseAPI
  {
    Apply(prim)
  }
}

/* ----- ParticleFieldSphericalHarmonicsAttributeAPI. ----- */

public typealias UsdVolParticleFieldSphericalHarmonicsAttributeAPI = Pixar.UsdVolParticleFieldSphericalHarmonicsAttributeAPI

public extension UsdVol
{
  /// A ParticleField related applied schema that provides spherical harmonics attributes to define
  /// the radiance of the particles.
  typealias ParticleFieldSphericalHarmonicsAttributeAPI = UsdVolParticleFieldSphericalHarmonicsAttributeAPI

  /// What ``ParticleFieldSphericalHarmonicsAttributeAPI`` shares with the schemas that build on it.
  protocol ParticleFieldSphericalHarmonicsAttributeAPISchema: Usd.Schema, UsdVol.ParticleFieldRadianceBaseAPISchema, Usd.Namespaces.HasRadiance
  {}
}

private enum UsdVolParticleFieldSphericalHarmonicsAttributeAPIKeys
{
  static let radiance_sphericalHarmonicsDegree = Usd.UniformProperty<Int32>("radiance:sphericalHarmonicsDegree", .int, 3)
  static let radiance_sphericalHarmonicsCoefficients = Usd.Property<Vt.Vec3fArray?>("radiance:sphericalHarmonicsCoefficients", .float3Array, nil)
  static let radiance_sphericalHarmonicsCoefficientsh = Usd.Property<Vt.Vec3hArray?>("radiance:sphericalHarmonicsCoefficientsh", .half3Array, nil)
}

extension UsdVol.ParticleFieldSphericalHarmonicsAttributeAPI: UsdVol.ParticleFieldSphericalHarmonicsAttributeAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("ParticleFieldSphericalHarmonicsAttributeAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdVol.ParticleFieldSphericalHarmonicsAttributeAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Radiance.Keys where Holder: UsdVol.ParticleFieldSphericalHarmonicsAttributeAPISchema
{
  /// The highest degree of the spherical harmonics. A degree of N implies a coefficient element size
  /// (per particle) of (N+1)*(N+1) values. The spherical harmonics degree is the same for all
  /// particles in the ParticleField.
  var sphericalHarmonicsDegree: Usd.UniformProperty<Int32>
  {
    UsdVolParticleFieldSphericalHarmonicsAttributeAPIKeys.radiance_sphericalHarmonicsDegree
  }

  /// Flattened array of SH coefficients. The SH coefficients are grouped in the array by particle,
  /// meaning each particle has N contiguous coefficients, Y(m,l) sorted first by order (m) and then
  /// within the order by index (l). A renderer can compute an element size per particle based on the
  /// SH degree, and use that to stripe the array by particle.
  var sphericalHarmonicsCoefficients: Usd.Property<Vt.Vec3fArray?>
  {
    UsdVolParticleFieldSphericalHarmonicsAttributeAPIKeys.radiance_sphericalHarmonicsCoefficients
  }

  /// Flattened array of SH coefficients. The SH coefficients are grouped in the array by particle,
  /// meaning each particle has N contiguous coefficients, Y(m,l) sorted first by order (m) and then
  /// within the order by index (l). A renderer can compute an element size per particle based on the
  /// SH degree, and use that to stripe the array by particle.
  var sphericalHarmonicsCoefficientsh: Usd.Property<Vt.Vec3hArray?>
  {
    UsdVolParticleFieldSphericalHarmonicsAttributeAPIKeys.radiance_sphericalHarmonicsCoefficientsh
  }
}

/* ----- ParticleField3DGaussianSplat. ----- */

public typealias UsdVolParticleField3DGaussianSplat = Pixar.UsdVolParticleField3DGaussianSplat

public extension UsdVol
{
  /// This is a concrete ParticleField representing the original 3D Gaussian Splats technique
  /// (https://arxiv.org/abs/2308.04079).
  typealias ParticleField3DGaussianSplat = UsdVolParticleField3DGaussianSplat
}

public extension UsdVol.ParticleField3DGaussianSplat
{
  /// The values the schema allows for `projectionModeHint`.
  struct ProjectionModeHint: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let perspective = Self("perspective")
    public static let tangential = Self("tangential")

    public static let allCases: [Self] = [.perspective, .tangential]
  }

  /// The values the schema allows for `sortingModeHint`.
  struct SortingModeHint: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let zDepth = Self("zDepth")
    public static let cameraDistance = Self("cameraDistance")
    public static let rayHitDistance = Self("rayHitDistance")

    public static let allCases: [Self] = [.zDepth, .cameraDistance, .rayHitDistance]
  }
}

private enum UsdVolParticleField3DGaussianSplatKeys
{
  static let projectionModeHint = Usd.UniformProperty<UsdVol.ParticleField3DGaussianSplat.ProjectionModeHint>("projectionModeHint", .token, .perspective)
  static let sortingModeHint = Usd.UniformProperty<UsdVol.ParticleField3DGaussianSplat.SortingModeHint>("sortingModeHint", .token, .zDepth)
}

extension UsdVol.ParticleField3DGaussianSplat: UsdVol.ParticleFieldSchema, UsdVol.ParticleFieldPositionAttributeAPISchema, UsdVol.ParticleFieldOrientationAttributeAPISchema, UsdVol.ParticleFieldScaleAttributeAPISchema, UsdVol.ParticleFieldOpacityAttributeAPISchema, UsdVol.ParticleFieldKernelGaussianEllipsoidAPISchema, UsdVol.ParticleFieldSphericalHarmonicsAttributeAPISchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("ParticleField3DGaussianSplat")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdVol.ParticleField3DGaussianSplat
{
  /// A hint for the renderer on how to project the gaussian to achieve a perspective correct view.
  /// Renderers are free to ignore this, but the hint is often valuable to tune the rendering of the
  /// scene. It often corresponds to a choice made when training the data.
  var projectionModeHint: Usd.UniformProperty<UsdVol.ParticleField3DGaussianSplat.ProjectionModeHint>
  {
    UsdVolParticleField3DGaussianSplatKeys.projectionModeHint
  }

  /// A hint for the renderer on how to sort the gaussians while drawing. Renderers are free to ignore
  /// this, but the hint is often valuable to tune the rendering of the scene. It often corresponds to
  /// a choice made when training the data.
  var sortingModeHint: Usd.UniformProperty<UsdVol.ParticleField3DGaussianSplat.SortingModeHint>
  {
    UsdVolParticleField3DGaussianSplatKeys.sortingModeHint
  }
}
