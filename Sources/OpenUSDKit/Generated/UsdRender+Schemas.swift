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

#if canImport(UsdRender)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdRender
  import Vt
#else
  import OpenUSD
#endif

/* ----- RenderSettingsBase. ----- */

public typealias UsdRenderSettingsBase = Pixar.UsdRenderSettingsBase

public extension UsdRender
{
  /// Abstract base class that defines render settings that can be specified on either a
  /// RenderSettings prim or a RenderProduct prim.
  typealias SettingsBase = UsdRenderSettingsBase

  /// What ``SettingsBase`` shares with the schemas that build on it.
  protocol SettingsBaseSchema: Usd.TypedSchema
  {}
}

public extension UsdRender.SettingsBase
{
  /// The values the schema allows for `aspectRatioConformPolicy`.
  struct AspectRatioConformPolicy: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let expandAperture = Self("expandAperture")
    public static let cropAperture = Self("cropAperture")
    public static let adjustApertureWidth = Self("adjustApertureWidth")
    public static let adjustApertureHeight = Self("adjustApertureHeight")
    public static let adjustPixelAspectRatio = Self("adjustPixelAspectRatio")

    public static let allCases: [Self] = [.expandAperture, .cropAperture, .adjustApertureWidth, .adjustApertureHeight, .adjustPixelAspectRatio]
  }
}

private enum UsdRenderSettingsBaseKeys
{
  static let camera = Usd.RelationshipKey(name: "camera")
  static let resolution = Usd.UniformProperty<Gf.Vec2i>("resolution", .int2, Gf.Vec2i(2048, 1080))
  static let pixelAspectRatio = Usd.UniformProperty<Float>("pixelAspectRatio", .float, 1.0)
  static let aspectRatioConformPolicy = Usd.UniformProperty<UsdRender.SettingsBase.AspectRatioConformPolicy>("aspectRatioConformPolicy", .token, .expandAperture)
  static let dataWindowNDC = Usd.UniformProperty<Gf.Vec4f>("dataWindowNDC", .float4, Gf.Vec4f(0.0, 0.0, 1.0, 1.0))
  static let instantaneousShutter = Usd.UniformProperty<Bool>("instantaneousShutter", .bool, false)
  static let disableMotionBlur = Usd.UniformProperty<Bool>("disableMotionBlur", .bool, false)
  static let disableDepthOfField = Usd.UniformProperty<Bool>("disableDepthOfField", .bool, false)
}

extension UsdRender.SettingsBase: UsdRender.SettingsBaseSchema
{
  public static let schemaType = Tf.Token("RenderSettingsBase")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder: UsdRender.SettingsBaseSchema
{
  /// The _camera_ relationship specifies the primary camera to use in a render. It must target a
  /// UsdGeomCamera.
  var camera: Usd.RelationshipKey
  {
    UsdRenderSettingsBaseKeys.camera
  }

  /// The image pixel resolution, corresponding to the camera's screen window.
  var resolution: Usd.UniformProperty<Gf.Vec2i>
  {
    UsdRenderSettingsBaseKeys.resolution
  }

  /// The aspect ratio (width/height) of image pixels.. The default ratio 1.0 indicates square pixels.
  var pixelAspectRatio: Usd.UniformProperty<Float>
  {
    UsdRenderSettingsBaseKeys.pixelAspectRatio
  }

  /// Indicates the policy to use to resolve an aspect ratio mismatch between the camera aperture and
  /// image settings.
  var aspectRatioConformPolicy: Usd.UniformProperty<UsdRender.SettingsBase.AspectRatioConformPolicy>
  {
    UsdRenderSettingsBaseKeys.aspectRatioConformPolicy
  }

  /// dataWindowNDC specifies the axis-aligned rectangular region in the adjusted aperture window
  /// within which the renderer should produce data.
  var dataWindowNDC: Usd.UniformProperty<Gf.Vec4f>
  {
    UsdRenderSettingsBaseKeys.dataWindowNDC
  }

  /// Deprecated - use disableMotionBlur instead. Override the targeted _camera_'s _shutterClose_ to
  /// be equal to the value of its _shutterOpen_, to produce a zero-width shutter interval. This gives
  /// us a convenient way to disable motion blur.
  var instantaneousShutter: Usd.UniformProperty<Bool>
  {
    UsdRenderSettingsBaseKeys.instantaneousShutter
  }

  /// Disable all motion blur by setting the shutter interval of the targeted camera to [0,0] - that
  /// is, take only one sample, namely at the current time code.
  var disableMotionBlur: Usd.UniformProperty<Bool>
  {
    UsdRenderSettingsBaseKeys.disableMotionBlur
  }

  /// Disable all depth of field by setting F-stop of the targeted camera to infinity.
  var disableDepthOfField: Usd.UniformProperty<Bool>
  {
    UsdRenderSettingsBaseKeys.disableDepthOfField
  }
}

/* ----- RenderSettings. ----- */

public typealias UsdRenderSettings = Pixar.UsdRenderSettings

public extension UsdRender
{
  /// A UsdRenderSettings prim specifies global settings for a render process, including an
  /// enumeration of the RenderProducts that should result, and the UsdGeomImageable purposes that
  /// should be rendered. UsdRenderHowSettingsAffectRendering
  typealias Settings = UsdRenderSettings
}

private enum UsdRenderSettingsKeys
{
  static let products = Usd.RelationshipKey(name: "products")
  static let includedPurposes = Usd.UniformProperty<Vt.TokenArray>("includedPurposes", .tokenArray, [Tf.Token("default"), Tf.Token("render")])
  static let materialBindingPurposes = Usd.UniformProperty<Vt.TokenArray>("materialBindingPurposes", .tokenArray, [Tf.Token("full"), Tf.Token("")])
  static let renderingColorSpace = Usd.UniformProperty<Tf.Token?>("renderingColorSpace", .token, nil)
}

extension UsdRender.Settings: UsdRender.SettingsBaseSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("RenderSettings")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdRender.Settings
{
  /// The set of RenderProducts the render should produce. This relationship should target
  /// UsdRenderProduct prims. If no _products_ are specified, an application should produce an rgb
  /// image according to the RenderSettings configuration, to a default display or image name.
  var products: Usd.RelationshipKey
  {
    UsdRenderSettingsKeys.products
  }

  /// The list of UsdGeomImageable _purpose_ values that should be included in the render. Note this
  /// cannot be specified per-RenderProduct because it is a statement of which geometry is present.
  var includedPurposes: Usd.UniformProperty<Vt.TokenArray>
  {
    UsdRenderSettingsKeys.includedPurposes
  }

  /// Ordered list of material purposes to consider when resolving material bindings in the scene. The
  /// empty string indicates the "allPurpose" binding.
  var materialBindingPurposes: Usd.UniformProperty<Vt.TokenArray>
  {
    UsdRenderSettingsKeys.materialBindingPurposes
  }

  /// Describes a renderer's working (linear) colorSpace where all the renderer/shader math is
  /// expected to happen. When no renderingColorSpace is provided, renderer should use its own
  /// default.
  var renderingColorSpace: Usd.UniformProperty<Tf.Token?>
  {
    UsdRenderSettingsKeys.renderingColorSpace
  }
}

/* ----- RenderVar. ----- */

public typealias UsdRenderVar = Pixar.UsdRenderVar

public extension UsdRender
{
  /// A UsdRenderVar describes a custom data variable for a render to produce. The prim describes the
  /// source of the data, which can be a shader output or an LPE (Light Path Expression), and also
  /// allows encoding of (generally renderer-specific) parameters that configure the renderer for
  /// computing the variable.
  typealias Var = UsdRenderVar
}

public extension UsdRender.Var
{
  /// The values the schema allows for `sourceType`.
  struct SourceType: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let raw = Self("raw")
    public static let primvar = Self("primvar")
    public static let lpe = Self("lpe")
    public static let intrinsic = Self("intrinsic")

    public static let allCases: [Self] = [.raw, .primvar, .lpe, .intrinsic]
  }
}

private enum UsdRenderVarKeys
{
  static let dataType = Usd.UniformProperty<Tf.Token>("dataType", .token, Tf.Token("color3f"))
  static let sourceName = Usd.UniformProperty<String>("sourceName", .string, "")
  static let sourceType = Usd.UniformProperty<UsdRender.Var.SourceType>("sourceType", .token, .raw)
}

extension UsdRender.Var: Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("RenderVar")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdRender.Var
{
  /// The type of this channel, as a USD attribute type.
  var dataType: Usd.UniformProperty<Tf.Token>
  {
    UsdRenderVarKeys.dataType
  }

  /// The renderer should look for an output of this name as the computed value for the RenderVar.
  var sourceName: Usd.UniformProperty<String>
  {
    UsdRenderVarKeys.sourceName
  }

  /// Indicates the type of the source.
  var sourceType: Usd.UniformProperty<UsdRender.Var.SourceType>
  {
    UsdRenderVarKeys.sourceType
  }
}

/* ----- RenderProduct. ----- */

public typealias UsdRenderProduct = Pixar.UsdRenderProduct

public extension UsdRender
{
  /// A UsdRenderProduct describes an image or other file-like artifact produced by a render. A
  /// RenderProduct combines one or more RenderVars into a file or interactive buffer. It also
  /// provides all the controls established in UsdRenderSettingsBase as optional overrides to whatever
  /// the owning UsdRenderSettings prim dictates.
  typealias Product = UsdRenderProduct
}

public extension UsdRender.Product
{
  /// The values the schema allows for `productType`.
  struct ProductType: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let raster = Self("raster")
    public static let deepRaster = Self("deepRaster")

    public static let allCases: [Self] = [.raster, .deepRaster]
  }
}

private enum UsdRenderProductKeys
{
  static let productType = Usd.UniformProperty<UsdRender.Product.ProductType>("productType", .token, .raster)
  static let productName = Usd.Property<Tf.Token>("productName", .token, Tf.Token(""))
  static let orderedVars = Usd.RelationshipKey(name: "orderedVars")
}

extension UsdRender.Product: UsdRender.SettingsBaseSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("RenderProduct")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdRender.Product
{
  /// The type of output to produce. Allowed values are ones most renderers should be able to support.
  /// Renderers that support custom output types are encouraged to supply an applied API schema that
  /// will add an `token myRenderContext:productType` attribute (e.g. `token ri:productType`), which
  /// will override this attribute's value for that renderer.
  var productType: Usd.UniformProperty<UsdRender.Product.ProductType>
  {
    UsdRenderProductKeys.productType
  }

  /// Specifies the name that the output/display driver should give the product. This is provided
  /// as-authored to the driver, whose responsibility it is to situate the product on a filesystem or
  /// other storage, in the desired location.
  var productName: Usd.Property<Tf.Token>
  {
    UsdRenderProductKeys.productName
  }

  /// Specifies the RenderVars that should be consumed and combined into the final product. If
  /// ordering is relevant to the output driver, then the ordering of targets in this relationship
  /// provides the order to use.
  var orderedVars: Usd.RelationshipKey
  {
    UsdRenderProductKeys.orderedVars
  }
}

/* ----- RenderPass. ----- */

public typealias UsdRenderPass = Pixar.UsdRenderPass

public extension UsdRender
{
  /// A RenderPass prim encapsulates necessary information to generate multi-pass renders. In a
  /// multi-pass render, multiple invocations ("passes") of the rendering process are used to generate
  /// products using potentially distinct configurations of the stage and renderer.
  typealias Pass = UsdRenderPass
}

private enum UsdRenderPassKeys
{
  static let passType = Usd.UniformProperty<Tf.Token?>("passType", .token, nil)
  static let command = Usd.UniformProperty<[String]?>("command", .stringArray, nil)
  static let renderSource = Usd.RelationshipKey(name: "renderSource")
  static let inputPasses = Usd.RelationshipKey(name: "inputPasses")
  static let fileName = Usd.UniformProperty<Sdf.AssetPath?>("fileName", .asset, nil)
}

extension UsdRender.Pass: Usd.ConcreteSchema, Usd.Namespaces.HasCollection
{
  public static let schemaType = Tf.Token("RenderPass")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdRender.Pass
{
  /// A string used to categorize differently structured or executed types of passes within a
  /// customized pipeline.
  var passType: Usd.UniformProperty<Tf.Token?>
  {
    UsdRenderPassKeys.passType
  }

  /// The command to run in order to generate renders for this pass. The job submission code can use
  /// this to properly send tasks to the job scheduling software that will generate products.
  var command: Usd.UniformProperty<[String]?>
  {
    UsdRenderPassKeys.command
  }

  /// The source prim to render from. If _fileName_ is not present, the source is assumed to be a
  /// RenderSettings prim present in the current Usd stage. If fileName is present, the source should
  /// be found in the file there. This relationship might target a string attribute on this or another
  /// prim that identifies the appropriate object in the external container.
  var renderSource: Usd.RelationshipKey
  {
    UsdRenderPassKeys.renderSource
  }

  /// The set of other Passes that this Pass depends on in order to be constructed properly. For
  /// example, a Pass A may generate a texture, which is then used as an input to Pass B.
  var inputPasses: Usd.RelationshipKey
  {
    UsdRenderPassKeys.inputPasses
  }

  /// The asset that contains the rendering prims or other information needed to render this pass.
  var fileName: Usd.UniformProperty<Sdf.AssetPath?>
  {
    UsdRenderPassKeys.fileName
  }
}

public extension Usd.Properties.Collection.Keys where Holder == UsdRender.Pass
{
  /// The renderVisibility collection, which is always there.
  var renderVisibility: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("renderVisibility")
  }

  /// The cameraVisibility collection, which is always there.
  var cameraVisibility: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("cameraVisibility")
  }

  /// The prune collection, which is always there.
  var prune: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("prune")
  }

  /// The matte collection, which is always there.
  var matte: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("matte")
  }
}
