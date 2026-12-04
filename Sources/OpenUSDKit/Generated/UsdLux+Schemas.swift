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

#if canImport(UsdLux)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdLux
  import Vt
#else
  import OpenUSD
#endif

/* ----- LightAPI. ----- */

public typealias UsdLuxLightAPI = Pixar.UsdLuxLightAPI

public extension UsdLux
{
  /// API schema that imparts the quality of being a light onto a prim.
  typealias LightAPI = UsdLuxLightAPI

  /// What ``LightAPI`` shares with the schemas that build on it.
  protocol LightAPISchema: Usd.Schema, Usd.Namespaces.HasCollection, Usd.Namespaces.HasInputs, Usd.Namespaces.HasLight
  {}
}

public extension UsdLux.LightAPI
{
  /// The values the schema allows for `light:materialSyncMode`.
  struct MaterialSyncMode: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let materialGlowTintsLight = Self("materialGlowTintsLight")
    public static let independent = Self("independent")
    public static let noMaterialResponse = Self("noMaterialResponse")

    public static let allCases: [Self] = [.materialGlowTintsLight, .independent, .noMaterialResponse]
  }
}

private enum UsdLuxLightAPIKeys
{
  static let light_shaderId = Usd.UniformProperty<Tf.Token>("light:shaderId", .token, Tf.Token(""))
  static let light_materialSyncMode = Usd.UniformProperty<UsdLux.LightAPI.MaterialSyncMode>("light:materialSyncMode", .token, .noMaterialResponse)
  static let inputs_intensity = Usd.Property<Float>("inputs:intensity", .float, 1)
  static let inputs_exposure = Usd.Property<Float>("inputs:exposure", .float, 0)
  static let inputs_diffuse = Usd.Property<Float>("inputs:diffuse", .float, 1.0)
  static let inputs_specular = Usd.Property<Float>("inputs:specular", .float, 1.0)
  static let inputs_normalize = Usd.Property<Bool>("inputs:normalize", .bool, false)
  static let inputs_color = Usd.Property<Gf.Vec3f>("inputs:color", .color3f, Gf.Vec3f(1, 1, 1))
  static let inputs_enableColorTemperature = Usd.Property<Bool>("inputs:enableColorTemperature", .bool, false)
  static let inputs_colorTemperature = Usd.Property<Float>("inputs:colorTemperature", .float, 6500)
  static let light_filters = Usd.RelationshipKey(name: "light:filters")
}

extension UsdLux.LightAPI: UsdLux.LightAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("LightAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.LightAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Collection.Keys where Holder: UsdLux.LightAPISchema
{
  /// The lightLink collection, which is always there.
  var lightLink: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("lightLink")
  }

  /// The shadowLink collection, which is always there.
  var shadowLink: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("shadowLink")
  }
}

public extension Usd.Properties.Inputs.Keys where Holder: UsdLux.LightAPISchema
{
  /// Scales the brightness of the light linearly.
  var intensity: Usd.Property<Float>
  {
    UsdLuxLightAPIKeys.inputs_intensity
  }

  /// Scales the brightness of the light exponentially as a power of 2 (similar to an F-stop control
  /// over exposure). The result is multiplied against the intensity:
  var exposure: Usd.Property<Float>
  {
    UsdLuxLightAPIKeys.inputs_exposure
  }

  /// A multiplier for the effect of this light on the diffuse response of materials. This is a
  /// non-physical control.
  var diffuse: Usd.Property<Float>
  {
    UsdLuxLightAPIKeys.inputs_diffuse
  }

  /// A multiplier for the effect of this light on the specular response of materials. This is a
  /// non-physical control.
  var specular: Usd.Property<Float>
  {
    UsdLuxLightAPIKeys.inputs_specular
  }

  /// Normalizes the emission such that the power of the light remains constant while altering the
  /// size of the light, by dividing the luminance by the world-space surface area of the light.
  var normalize: Usd.Property<Bool>
  {
    UsdLuxLightAPIKeys.inputs_normalize
  }

  /// The color of emitted light, in the rendering color space.
  var color: Usd.Property<Gf.Vec3f>
  {
    UsdLuxLightAPIKeys.inputs_color
  }

  /// Enables using colorTemperature.
  var enableColorTemperature: Usd.Property<Bool>
  {
    UsdLuxLightAPIKeys.inputs_enableColorTemperature
  }

  /// Color temperature, in degrees Kelvin, representing the white point. The default is a common
  /// white point, D65. Lower values are warmer and higher values are cooler. The valid range is from
  /// 1000 to 10000. Only takes effect when enableColorTemperature is set to true. When active, the
  /// computed result multiplies against the color attribute. See UsdLuxBlackbodyTemperatureAsRgb().
  var colorTemperature: Usd.Property<Float>
  {
    UsdLuxLightAPIKeys.inputs_colorTemperature
  }
}

public extension Usd.Properties.Light.Keys where Holder: UsdLux.LightAPISchema
{
  /// Default ID for the light's shader. This defines the shader ID for this light when a render
  /// context specific shader ID is not available.
  var shaderId: Usd.UniformProperty<Tf.Token>
  {
    UsdLuxLightAPIKeys.light_shaderId
  }

  /// For a LightAPI applied to geometry that has a bound Material, which is entirely or partly
  /// emissive, this specifies the relationship of the Material response to the lighting response.
  /// Valid values are: - materialGlowTintsLight: All primary and secondary rays see the emissive/glow
  /// response as dictated by the bound Material while the base color seen by light rays (which is
  /// then modulated by all of the other LightAPI controls) is the multiplication of the color feeding
  /// the emission/glow input of the Material (i.e. its surface or volume shader) with the scalar or
  /// pattern input to *inputs:color*. This allows the light's color to tint the geometry's glow color
  /// while preserving access to intensity and other light controls as ways to further modulate the
  /// illumination. - independent: All primary and secondary rays see the emissive/glow response as
  /// dictated by the bound Material, while the base color seen by light rays is determined solely by
  /// *inputs:color*. Note that for partially emissive geometry (in which some parts are reflective
  /// rather than emissive), a suitable pattern must be connected to the light's color input, or else
  /// the light will radiate uniformly from the geometry. - noMaterialResponse: The geometry behaves
  /// as if there is no Material bound at all, i.e. there is no diffuse, specular, or transmissive
  /// response. The base color of light rays is entirely controlled by the *inputs:color*. This is the
  /// standard mode for "canonical" lights in UsdLux and indicates to renderers that a Material will
  /// either never be bound or can always be ignored.
  var materialSyncMode: Usd.UniformProperty<UsdLux.LightAPI.MaterialSyncMode>
  {
    UsdLuxLightAPIKeys.light_materialSyncMode
  }

  /// Relationship to the light filters that apply to this light.
  var filters: Usd.RelationshipKey
  {
    UsdLuxLightAPIKeys.light_filters
  }
}

/* ----- MeshLightAPI. ----- */

public typealias UsdLuxMeshLightAPI = Pixar.UsdLuxMeshLightAPI

public extension UsdLux
{
  /// This is the preferred API schema to apply to Mesh type prims when adding light behaviors to a
  /// mesh. At its base, this API schema has the built-in behavior of applying LightAPI to the mesh
  /// and overriding the default materialSyncMode to allow the emission/glow of the bound material to
  /// affect the color of the light. But, it additionally serves as a hook for plugins to attach
  /// additional properties to "mesh lights" through the creation of API schemas which are authored to
  /// auto-apply to MeshLightAPI. Usd_AutoAppliedAPISchemas
  typealias MeshLightAPI = UsdLuxMeshLightAPI
}

extension UsdLux.MeshLightAPI: UsdLux.LightAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("MeshLightAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.MeshLightAPI
  {
    Apply(prim)
  }
}

/* ----- VolumeLightAPI. ----- */

public typealias UsdLuxVolumeLightAPI = Pixar.UsdLuxVolumeLightAPI

public extension UsdLux
{
  /// This is the preferred API schema to apply to Volume type prims when adding light behaviors to a
  /// volume. At its base, this API schema has the built-in behavior of applying LightAPI to the
  /// volume and overriding the default materialSyncMode to allow the emission/glow of the bound
  /// material to affect the color of the light. But, it additionally serves as a hook for plugins to
  /// attach additional properties to "volume lights" through the creation of API schemas which are
  /// authored to auto-apply to VolumeLightAPI. Usd_AutoAppliedAPISchemas
  typealias VolumeLightAPI = UsdLuxVolumeLightAPI
}

extension UsdLux.VolumeLightAPI: UsdLux.LightAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("VolumeLightAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.VolumeLightAPI
  {
    Apply(prim)
  }
}

/* ----- LightListAPI. ----- */

public typealias UsdLuxLightListAPI = Pixar.UsdLuxLightListAPI

public extension UsdLux
{
  /// API schema to support discovery and publishing of lights in a scene.
  typealias LightListAPI = UsdLuxLightListAPI
}

public extension UsdLux.LightListAPI
{
  /// The values the schema allows for `lightList:cacheBehavior`.
  struct LightListCacheBehavior: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let consumeAndHalt = Self("consumeAndHalt")
    public static let consumeAndContinue = Self("consumeAndContinue")
    public static let ignore = Self("ignore")

    public static let allCases: [Self] = [.consumeAndHalt, .consumeAndContinue, .ignore]
  }
}

private enum UsdLuxLightListAPIKeys
{
  static let lightList = Usd.RelationshipKey(name: "lightList")
  static let lightList_cacheBehavior = Usd.Property<UsdLux.LightListAPI.LightListCacheBehavior?>("lightList:cacheBehavior", .token, nil)
}

extension UsdLux.LightListAPI: Usd.SingleApplySchema, Usd.Namespaces.HasLightList
{
  public static let schemaType = Tf.Token("LightListAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.LightListAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.LightListAPI
{
  /// Relationship to lights in the scene.
  var lightList: Usd.RelationshipKey
  {
    UsdLuxLightListAPIKeys.lightList
  }
}

public extension Usd.Properties.LightList.Keys where Holder == UsdLux.LightListAPI
{
  /// Controls how the lightList should be interpreted. Valid values are: - consumeAndHalt: The
  /// lightList should be consulted, and if it exists, treated as a final authoritative statement of
  /// any lights that exist at or below this prim, halting recursive discovery of lights. -
  /// consumeAndContinue: The lightList should be consulted, but recursive traversal over nameChildren
  /// should continue in case additional lights are added by descendants. - ignore: The lightList
  /// should be entirely ignored. This provides a simple way to temporarily invalidate an existing
  /// cache. This is the fallback behavior.
  var cacheBehavior: Usd.Property<UsdLux.LightListAPI.LightListCacheBehavior?>
  {
    UsdLuxLightListAPIKeys.lightList_cacheBehavior
  }
}

/* ----- ListAPI. ----- */

public typealias UsdLuxListAPI = Pixar.UsdLuxListAPI

public extension UsdLux
{
  /// Use LightListAPI instead
  typealias ListAPI = UsdLuxListAPI
}

public extension UsdLux.ListAPI
{
  /// The values the schema allows for `lightList:cacheBehavior`.
  struct LightListCacheBehavior: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let consumeAndHalt = Self("consumeAndHalt")
    public static let consumeAndContinue = Self("consumeAndContinue")
    public static let ignore = Self("ignore")

    public static let allCases: [Self] = [.consumeAndHalt, .consumeAndContinue, .ignore]
  }
}

private enum UsdLuxListAPIKeys
{
  static let lightList = Usd.RelationshipKey(name: "lightList")
  static let lightList_cacheBehavior = Usd.Property<UsdLux.ListAPI.LightListCacheBehavior?>("lightList:cacheBehavior", .token, nil)
}

extension UsdLux.ListAPI: Usd.SingleApplySchema, Usd.Namespaces.HasLightList
{
  public static let schemaType = Tf.Token("ListAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.ListAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.ListAPI
{
  /// Relationship to lights in the scene.
  var lightList: Usd.RelationshipKey
  {
    UsdLuxListAPIKeys.lightList
  }
}

public extension Usd.Properties.LightList.Keys where Holder == UsdLux.ListAPI
{
  /// Controls how the lightList should be interpreted. Valid values are: - consumeAndHalt: The
  /// lightList should be consulted, and if it exists, treated as a final authoritative statement of
  /// any lights that exist at or below this prim, halting recursive discovery of lights. -
  /// consumeAndContinue: The lightList should be consulted, but recursive traversal over nameChildren
  /// should continue in case additional lights are added by descendants. - ignore: The lightList
  /// should be entirely ignored. This provides a simple way to temporarily invalidate an existing
  /// cache. This is the fallback behavior.
  var cacheBehavior: Usd.Property<UsdLux.ListAPI.LightListCacheBehavior?>
  {
    UsdLuxListAPIKeys.lightList_cacheBehavior
  }
}

/* ----- ShapingAPI. ----- */

public typealias UsdLuxShapingAPI = Pixar.UsdLuxShapingAPI

public extension UsdLux
{
  /// Controls for shaping a light's emission.
  typealias ShapingAPI = UsdLuxShapingAPI
}

private enum UsdLuxShapingAPIKeys
{
  static let inputs_shaping_focus = Usd.Property<Float>("inputs:shaping:focus", .float, 0)
  static let inputs_shaping_focusTint = Usd.Property<Gf.Vec3f>("inputs:shaping:focusTint", .color3f, Gf.Vec3f(0, 0, 0))
  static let inputs_shaping_cone_angle = Usd.Property<Float>("inputs:shaping:cone:angle", .float, 90)
  static let inputs_shaping_cone_softness = Usd.Property<Float>("inputs:shaping:cone:softness", .float, 0)
  static let inputs_shaping_ies_file = Usd.Property<Sdf.AssetPath?>("inputs:shaping:ies:file", .asset, nil)
  static let inputs_shaping_ies_angleScale = Usd.Property<Float>("inputs:shaping:ies:angleScale", .float, 0)
  static let inputs_shaping_ies_normalize = Usd.Property<Bool>("inputs:shaping:ies:normalize", .bool, false)
}

extension UsdLux.ShapingAPI: Usd.SingleApplySchema, Usd.Namespaces.HasInputsShapingCone, Usd.Namespaces.HasInputsShapingIes
{
  public static let schemaType = Tf.Token("ShapingAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.ShapingAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Inputs.Shaping.Keys where Holder == UsdLux.ShapingAPI
{
  /// A control to shape the spread of light. Higher focus values pull light towards the center and
  /// narrow the spread.
  var focus: Usd.Property<Float>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_focus
  }

  /// Off-axis color tint. This tints the emission in the falloff region. The default tint is black.
  var focusTint: Usd.Property<Gf.Vec3f>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_focusTint
  }
}

public extension Usd.Properties.Inputs.Shaping.Cone.Keys where Holder == UsdLux.ShapingAPI
{
  /// Angular limit off the primary axis to restrict the light spread, in degrees.
  var angle: Usd.Property<Float>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_cone_angle
  }

  /// Controls the cutoff softness for cone angle.
  var softness: Usd.Property<Float>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_cone_softness
  }
}

public extension Usd.Properties.Inputs.Shaping.Ies.Keys where Holder == UsdLux.ShapingAPI
{
  /// An IES (Illumination Engineering Society) light profile describing the angular distribution of
  /// light.
  var file: Usd.Property<Sdf.AssetPath?>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_ies_file
  }

  /// Rescales the angular distribution of the IES profile.
  var angleScale: Usd.Property<Float>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_ies_angleScale
  }

  /// Normalizes the IES profile so that it affects the shaping of the light while preserving the
  /// overall energy output.
  var normalize: Usd.Property<Bool>
  {
    UsdLuxShapingAPIKeys.inputs_shaping_ies_normalize
  }
}

/* ----- ShadowAPI. ----- */

public typealias UsdLuxShadowAPI = Pixar.UsdLuxShadowAPI

public extension UsdLux
{
  /// Controls to refine a light's shadow behavior. These are non-physical controls that are valuable
  /// for visual lighting work.
  typealias ShadowAPI = UsdLuxShadowAPI
}

private enum UsdLuxShadowAPIKeys
{
  static let inputs_shadow_enable = Usd.Property<Bool>("inputs:shadow:enable", .bool, true)
  static let inputs_shadow_color = Usd.Property<Gf.Vec3f>("inputs:shadow:color", .color3f, Gf.Vec3f(0, 0, 0))
  static let inputs_shadow_distance = Usd.Property<Float>("inputs:shadow:distance", .float, -1.0)
  static let inputs_shadow_falloff = Usd.Property<Float>("inputs:shadow:falloff", .float, -1.0)
  static let inputs_shadow_falloffGamma = Usd.Property<Float>("inputs:shadow:falloffGamma", .float, 1.0)
}

extension UsdLux.ShadowAPI: Usd.SingleApplySchema, Usd.Namespaces.HasInputsShadow
{
  public static let schemaType = Tf.Token("ShadowAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdLux.ShadowAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Inputs.Shadow.Keys where Holder == UsdLux.ShadowAPI
{
  /// Enables shadows to be cast by this light.
  var enable: Usd.Property<Bool>
  {
    UsdLuxShadowAPIKeys.inputs_shadow_enable
  }

  /// The color of shadows cast by the light. This is a non-physical control. The default is to cast
  /// black shadows.
  var color: Usd.Property<Gf.Vec3f>
  {
    UsdLuxShadowAPIKeys.inputs_shadow_color
  }

  /// The maximum distance shadows are cast. The distance is measured as the distance between the
  /// point on the surface and the occluder. The default value (-1) indicates no limit.
  var distance: Usd.Property<Float>
  {
    UsdLuxShadowAPIKeys.inputs_shadow_distance
  }

  /// The size of the shadow falloff zone within the shadow max distance, which can be used to hide
  /// the hard cut-off for shadows seen stretching past the max distance. The falloff zone is the area
  /// that fades from full shadowing at the beginning of the falloff zone to no shadowing at the max
  /// distance from the occluder. The falloff zone distance cannot exceed the shadow max distance. A
  /// falloff value equal to or less than zero (with -1 as the default) indicates no falloff.
  var falloff: Usd.Property<Float>
  {
    UsdLuxShadowAPIKeys.inputs_shadow_falloff
  }

  /// A gamma (i.e., exponential) control over shadow strength with linear distance within the falloff
  /// zone. This controls the rate of the falloff. This requires the use of shadowDistance and
  /// shadowFalloff.
  var falloffGamma: Usd.Property<Float>
  {
    UsdLuxShadowAPIKeys.inputs_shadow_falloffGamma
  }
}

/* ----- LightFilter. ----- */

public typealias UsdLuxLightFilter = Pixar.UsdLuxLightFilter

public extension UsdLux
{
  /// A light filter modifies the effect of a light. Lights refer to filters via relationships so that
  /// filters may be shared.
  typealias LightFilter = UsdLuxLightFilter

  /// What ``LightFilter`` shares with the schemas that build on it.
  protocol LightFilterSchema: UsdGeom.XformableSchema, Usd.Namespaces.HasCollection, Usd.Namespaces.HasLightFilter
  {}
}

private enum UsdLuxLightFilterKeys
{
  static let lightFilter_shaderId = Usd.UniformProperty<Tf.Token>("lightFilter:shaderId", .token, Tf.Token(""))
}

extension UsdLux.LightFilter: UsdLux.LightFilterSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("LightFilter")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Collection.Keys where Holder: UsdLux.LightFilterSchema
{
  /// The filterLink collection, which is always there.
  var filterLink: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("filterLink")
  }
}

public extension Usd.Properties.LightFilter.Keys where Holder: UsdLux.LightFilterSchema
{
  /// Default ID for the light filter's shader. This defines the shader ID for this light filter when
  /// a render context specific shader ID is not available.
  var shaderId: Usd.UniformProperty<Tf.Token>
  {
    UsdLuxLightFilterKeys.lightFilter_shaderId
  }
}

/* ----- BoundableLightBase. ----- */

public typealias UsdLuxBoundableLightBase = Pixar.UsdLuxBoundableLightBase

public extension UsdLux
{
  /// Base class for intrinsic lights that are boundable.
  typealias BoundableLightBase = UsdLuxBoundableLightBase

  /// What ``BoundableLightBase`` shares with the schemas that build on it.
  protocol BoundableLightBaseSchema: UsdGeom.BoundableSchema, UsdLux.LightAPISchema
  {}
}

extension UsdLux.BoundableLightBase: UsdLux.BoundableLightBaseSchema
{
  public static let schemaType = Tf.Token("BoundableLightBase")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- NonboundableLightBase. ----- */

public typealias UsdLuxNonboundableLightBase = Pixar.UsdLuxNonboundableLightBase

public extension UsdLux
{
  /// Base class for intrinsic lights that are not boundable.
  typealias NonboundableLightBase = UsdLuxNonboundableLightBase

  /// What ``NonboundableLightBase`` shares with the schemas that build on it.
  protocol NonboundableLightBaseSchema: UsdGeom.XformableSchema, UsdLux.LightAPISchema
  {}
}

extension UsdLux.NonboundableLightBase: UsdLux.NonboundableLightBaseSchema
{
  public static let schemaType = Tf.Token("NonboundableLightBase")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- DistantLight. ----- */

public typealias UsdLuxDistantLight = Pixar.UsdLuxDistantLight

public extension UsdLux
{
  /// Light emitted from a distant source along the -Z axis. Also known as a directional light.
  typealias DistantLight = UsdLuxDistantLight
}

private enum UsdLuxDistantLightKeys
{
  static let inputs_angle = Usd.Property<Float>("inputs:angle", .float, 0.53)
}

extension UsdLux.DistantLight: UsdLux.NonboundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputs
{
  public static let schemaType = Tf.Token("DistantLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Inputs.Keys where Holder == UsdLux.DistantLight
{
  /// Angular diameter of the light in degrees. As an example, the Sun is approximately 0.53 degrees
  /// as seen from Earth. Higher values broaden the light and therefore soften shadow edges.
  var angle: Usd.Property<Float>
  {
    UsdLuxDistantLightKeys.inputs_angle
  }
}

/* ----- DiskLight. ----- */

public typealias UsdLuxDiskLight = Pixar.UsdLuxDiskLight

public extension UsdLux
{
  /// Light emitted from one side of a circular disk. The disk is centered in the XY plane and emits
  /// light along the -Z axis.
  typealias DiskLight = UsdLuxDiskLight
}

private enum UsdLuxDiskLightKeys
{
  static let inputs_radius = Usd.Property<Float>("inputs:radius", .float, 0.5)
}

extension UsdLux.DiskLight: UsdLux.BoundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputs
{
  public static let schemaType = Tf.Token("DiskLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Inputs.Keys where Holder == UsdLux.DiskLight
{
  /// Radius of the disk.
  var radius: Usd.Property<Float>
  {
    UsdLuxDiskLightKeys.inputs_radius
  }
}

/* ----- RectLight. ----- */

public typealias UsdLuxRectLight = Pixar.UsdLuxRectLight

public extension UsdLux
{
  /// Light emitted from one side of a rectangle. The rectangle is centered in the XY plane and emits
  /// light along the -Z axis. The rectangle is 1 unit in length in the X and Y axis. In the default
  /// position, a texture file's min coordinates should be at (+X, +Y) and max coordinates at (-X,
  /// -Y).
  typealias RectLight = UsdLuxRectLight
}

private enum UsdLuxRectLightKeys
{
  static let inputs_width = Usd.Property<Float>("inputs:width", .float, 1)
  static let inputs_height = Usd.Property<Float>("inputs:height", .float, 1)
  static let inputs_texture_file = Usd.Property<Sdf.AssetPath?>("inputs:texture:file", .asset, nil)
}

extension UsdLux.RectLight: UsdLux.BoundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputsTexture
{
  public static let schemaType = Tf.Token("RectLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Inputs.Keys where Holder == UsdLux.RectLight
{
  /// Width of the rectangle, in the local X axis.
  var width: Usd.Property<Float>
  {
    UsdLuxRectLightKeys.inputs_width
  }

  /// Height of the rectangle, in the local Y axis.
  var height: Usd.Property<Float>
  {
    UsdLuxRectLightKeys.inputs_height
  }
}

public extension Usd.Properties.Inputs.Texture.Keys where Holder == UsdLux.RectLight
{
  /// A color texture to use on the rectangle.
  var file: Usd.Property<Sdf.AssetPath?>
  {
    UsdLuxRectLightKeys.inputs_texture_file
  }
}

/* ----- SphereLight. ----- */

public typealias UsdLuxSphereLight = Pixar.UsdLuxSphereLight

public extension UsdLux
{
  /// Light emitted outward from a sphere.
  typealias SphereLight = UsdLuxSphereLight
}

private enum UsdLuxSphereLightKeys
{
  static let inputs_radius = Usd.Property<Float>("inputs:radius", .float, 0.5)
  static let treatAsPoint = Usd.Property<Bool>("treatAsPoint", .bool, false)
}

extension UsdLux.SphereLight: UsdLux.BoundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputs
{
  public static let schemaType = Tf.Token("SphereLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.SphereLight
{
  /// A hint that this light can be treated as a 'point' light (effectively, a zero-radius sphere) by
  /// renderers that benefit from non-area lighting. Renderers that only support area lights can
  /// disregard this.
  var treatAsPoint: Usd.Property<Bool>
  {
    UsdLuxSphereLightKeys.treatAsPoint
  }
}

public extension Usd.Properties.Inputs.Keys where Holder == UsdLux.SphereLight
{
  /// Radius of the sphere.
  var radius: Usd.Property<Float>
  {
    UsdLuxSphereLightKeys.inputs_radius
  }
}

/* ----- CylinderLight. ----- */

public typealias UsdLuxCylinderLight = Pixar.UsdLuxCylinderLight

public extension UsdLux
{
  /// Light emitted outward from a cylinder. The cylinder is centered at the origin and has its major
  /// axis on the X axis. The cylinder does not emit light from the flat end-caps.
  typealias CylinderLight = UsdLuxCylinderLight
}

private enum UsdLuxCylinderLightKeys
{
  static let inputs_length = Usd.Property<Float>("inputs:length", .float, 1)
  static let inputs_radius = Usd.Property<Float>("inputs:radius", .float, 0.5)
  static let treatAsLine = Usd.Property<Bool>("treatAsLine", .bool, false)
}

extension UsdLux.CylinderLight: UsdLux.BoundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputs
{
  public static let schemaType = Tf.Token("CylinderLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.CylinderLight
{
  /// A hint that this light can be treated as a 'line' light (effectively, a zero-radius cylinder) by
  /// renderers that benefit from non-area lighting. Renderers that only support area lights can
  /// disregard this.
  var treatAsLine: Usd.Property<Bool>
  {
    UsdLuxCylinderLightKeys.treatAsLine
  }
}

public extension Usd.Properties.Inputs.Keys where Holder == UsdLux.CylinderLight
{
  /// Length of the cylinder, in the local X axis.
  var length: Usd.Property<Float>
  {
    UsdLuxCylinderLightKeys.inputs_length
  }

  /// Radius of the cylinder.
  var radius: Usd.Property<Float>
  {
    UsdLuxCylinderLightKeys.inputs_radius
  }
}

/* ----- GeometryLight. ----- */

public typealias UsdLuxGeometryLight = Pixar.UsdLuxGeometryLight

public extension UsdLux
{
  /// Light emitted outward from a geometric prim (UsdGeomGprim), which is typically a mesh.
  typealias GeometryLight = UsdLuxGeometryLight
}

private enum UsdLuxGeometryLightKeys
{
  static let geometry = Usd.RelationshipKey(name: "geometry")
}

extension UsdLux.GeometryLight: UsdLux.NonboundableLightBaseSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("GeometryLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.GeometryLight
{
  /// Relationship to the geometry to use as the light source.
  var geometry: Usd.RelationshipKey
  {
    UsdLuxGeometryLightKeys.geometry
  }
}

/* ----- DomeLight. ----- */

public typealias UsdLuxDomeLight = Pixar.UsdLuxDomeLight

public extension UsdLux
{
  /// Light emitted inward from a distant external environment, such as a sky or IBL light probe.
  typealias DomeLight = UsdLuxDomeLight
}

public extension UsdLux.DomeLight
{
  /// The values the schema allows for `inputs:texture:format`.
  struct TextureFormat: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let automatic = Self("automatic")
    public static let latlong = Self("latlong")
    public static let mirroredBall = Self("mirroredBall")
    public static let angular = Self("angular")
    public static let cubeMapVerticalCross = Self("cubeMapVerticalCross")

    public static let allCases: [Self] = [.automatic, .latlong, .mirroredBall, .angular, .cubeMapVerticalCross]
  }
}

private enum UsdLuxDomeLightKeys
{
  static let inputs_texture_file = Usd.Property<Sdf.AssetPath?>("inputs:texture:file", .asset, nil)
  static let inputs_texture_format = Usd.Property<UsdLux.DomeLight.TextureFormat>("inputs:texture:format", .token, .automatic)
  static let portals = Usd.RelationshipKey(name: "portals")
  static let guideRadius = Usd.Property<Float>("guideRadius", .float, 1.0e5)
}

extension UsdLux.DomeLight: UsdLux.NonboundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputsTexture
{
  public static let schemaType = Tf.Token("DomeLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.DomeLight
{
  /// Optional portals to guide light sampling.
  var portals: Usd.RelationshipKey
  {
    UsdLuxDomeLightKeys.portals
  }

  /// The radius of guide geometry to use to visualize the dome light. The default is 1 km for scenes
  /// whose metersPerUnit is the USD default of 0.01 (i.e., 1 world unit is 1 cm).
  var guideRadius: Usd.Property<Float>
  {
    UsdLuxDomeLightKeys.guideRadius
  }
}

public extension Usd.Properties.Inputs.Texture.Keys where Holder == UsdLux.DomeLight
{
  /// A color texture to use on the dome, such as an HDR (high dynamic range) texture intended for IBL
  /// (image based lighting).
  var file: Usd.Property<Sdf.AssetPath?>
  {
    UsdLuxDomeLightKeys.inputs_texture_file
  }

  /// Specifies the parameterization of the color map file. Valid values are: - automatic: Tries to
  /// determine the layout from the file itself. For example, Renderman texture files embed an
  /// explicit parameterization. - latlong: Latitude as X, longitude as Y. - mirroredBall: An image of
  /// the environment reflected in a sphere, using an implicitly orthogonal projection. - angular:
  /// Similar to mirroredBall but the radial dimension is mapped linearly to the angle, providing
  /// better sampling at the edges. - cubeMapVerticalCross: A cube map with faces laid out as a
  /// vertical cross.
  var format: Usd.Property<UsdLux.DomeLight.TextureFormat>
  {
    UsdLuxDomeLightKeys.inputs_texture_format
  }
}

/* ----- DomeLight_1. ----- */

public typealias UsdLuxDomeLight_1 = Pixar.UsdLuxDomeLight_1

public extension UsdLux
{
  /// Light emitted inward from a distant external environment, such as a sky or IBL light probe.
  typealias DomeLight_1 = UsdLuxDomeLight_1
}

public extension UsdLux.DomeLight_1
{
  /// The values the schema allows for `inputs:texture:format`.
  struct TextureFormat: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let automatic = Self("automatic")
    public static let latlong = Self("latlong")
    public static let mirroredBall = Self("mirroredBall")
    public static let angular = Self("angular")
    public static let cubeMapVerticalCross = Self("cubeMapVerticalCross")

    public static let allCases: [Self] = [.automatic, .latlong, .mirroredBall, .angular, .cubeMapVerticalCross]
  }

  /// The values the schema allows for `poleAxis`.
  struct PoleAxis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let scene = Self("scene")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.scene, .y, .z]
  }
}

private enum UsdLuxDomeLight_1Keys
{
  static let inputs_texture_file = Usd.Property<Sdf.AssetPath?>("inputs:texture:file", .asset, nil)
  static let inputs_texture_format = Usd.Property<UsdLux.DomeLight_1.TextureFormat>("inputs:texture:format", .token, .automatic)
  static let portals = Usd.RelationshipKey(name: "portals")
  static let guideRadius = Usd.Property<Float>("guideRadius", .float, 1.0e5)
  static let poleAxis = Usd.UniformProperty<UsdLux.DomeLight_1.PoleAxis>("poleAxis", .token, .scene)
}

extension UsdLux.DomeLight_1: UsdLux.NonboundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputsTexture
{
  public static let schemaType = Tf.Token("DomeLight_1")
  public static let schemaFamily = Tf.Token("DomeLight")
  public static let schemaVersion: UInt32 = 1

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdLux.DomeLight_1
{
  /// Optional portals to guide light sampling.
  var portals: Usd.RelationshipKey
  {
    UsdLuxDomeLight_1Keys.portals
  }

  /// The radius of guide geometry to use to visualize the dome light. The default is 1 km for scenes
  /// whose metersPerUnit is the USD default of 0.01 (i.e., 1 world unit is 1 cm).
  var guideRadius: Usd.Property<Float>
  {
    UsdLuxDomeLight_1Keys.guideRadius
  }

  /// A token which indicates the starting alignment of the dome light's top pole. This alignment is
  /// for the dome itself and is *not* inherited by the namespace children of the dome. Valid values
  /// are: - scene: The dome light's top pole is aligned with the stage's up axis. - Y: The dome
  /// light's top pole is aligned with the +Y axis. - Z: The dome light's top pole is aligned with the
  /// +Z axis.
  var poleAxis: Usd.UniformProperty<UsdLux.DomeLight_1.PoleAxis>
  {
    UsdLuxDomeLight_1Keys.poleAxis
  }
}

public extension Usd.Properties.Inputs.Texture.Keys where Holder == UsdLux.DomeLight_1
{
  /// A color texture to use on the dome, such as an HDR (high dynamic range) texture intended for IBL
  /// (image based lighting).
  var file: Usd.Property<Sdf.AssetPath?>
  {
    UsdLuxDomeLight_1Keys.inputs_texture_file
  }

  /// Specifies the parameterization of the color map file. Valid values are: - automatic: Tries to
  /// determine the layout from the file itself. For example, Renderman texture files embed an
  /// explicit parameterization. - latlong: Latitude as X, longitude as Y. - mirroredBall: An image of
  /// the environment reflected in a sphere, using an implicitly orthogonal projection. - angular:
  /// Similar to mirroredBall but the radial dimension is mapped linearly to the angle, providing
  /// better sampling at the edges. - cubeMapVerticalCross: A cube map with faces laid out as a
  /// vertical cross.
  var format: Usd.Property<UsdLux.DomeLight_1.TextureFormat>
  {
    UsdLuxDomeLight_1Keys.inputs_texture_format
  }
}

/* ----- PortalLight. ----- */

public typealias UsdLuxPortalLight = Pixar.UsdLuxPortalLight

public extension UsdLux
{
  /// A rectangular portal in the local XY plane that guides sampling of a dome light. Transmits light
  /// in the -Z direction. The rectangle is 1 unit in length.
  typealias PortalLight = UsdLuxPortalLight
}

private enum UsdLuxPortalLightKeys
{
  static let inputs_width = Usd.Property<Float>("inputs:width", .float, 1)
  static let inputs_height = Usd.Property<Float>("inputs:height", .float, 1)
}

extension UsdLux.PortalLight: UsdLux.BoundableLightBaseSchema, Usd.ConcreteSchema, Usd.Namespaces.HasInputs
{
  public static let schemaType = Tf.Token("PortalLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Inputs.Keys where Holder == UsdLux.PortalLight
{
  /// Width of the portal rectangle in the local X axis.
  var width: Usd.Property<Float>
  {
    UsdLuxPortalLightKeys.inputs_width
  }

  /// Height of the portal rectangle in the local Y axis.
  var height: Usd.Property<Float>
  {
    UsdLuxPortalLightKeys.inputs_height
  }
}

/* ----- PluginLight. ----- */

public typealias UsdLuxPluginLight = Pixar.UsdLuxPluginLight

public extension UsdLux
{
  /// Light that provides properties that allow it to identify an external SdrShadingNode definition,
  /// through UsdShadeNodeDefAPI, that can be provided to render delegates without the need to provide
  /// a schema definition for the light's type.
  typealias PluginLight = UsdLuxPluginLight
}

extension UsdLux.PluginLight: UsdGeom.XformableSchema, UsdShade.NodeDefAPISchema, UsdLux.LightAPISchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("PluginLight")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- PluginLightFilter. ----- */

public typealias UsdLuxPluginLightFilter = Pixar.UsdLuxPluginLightFilter

public extension UsdLux
{
  /// Light filter that provides properties that allow it to identify an external SdrShadingNode
  /// definition, through UsdShadeNodeDefAPI, that can be provided to render delegates without the
  /// need to provide a schema definition for the light filter's type.
  typealias PluginLightFilter = UsdLuxPluginLightFilter
}

extension UsdLux.PluginLightFilter: UsdLux.LightFilterSchema, UsdShade.NodeDefAPISchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("PluginLightFilter")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}
