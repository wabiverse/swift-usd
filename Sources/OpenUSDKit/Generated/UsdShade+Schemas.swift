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

#if canImport(UsdShade)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdShade
  import Vt
#else
  import OpenUSD
#endif

/* ----- NodeGraph. ----- */

public typealias UsdShadeNodeGraph = Pixar.UsdShadeNodeGraph

public extension UsdShade
{
  /// A node-graph is a container for shading nodes, as well as other node-graphs. It has a public
  /// input interface and provides a list of public outputs.
  typealias NodeGraph = UsdShadeNodeGraph

  /// What ``NodeGraph`` shares with the schemas that build on it.
  protocol NodeGraphSchema: Usd.TypedSchema
  {}
}

extension UsdShade.NodeGraph: UsdShade.NodeGraphSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("NodeGraph")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- Material. ----- */

public typealias UsdShadeMaterial = Pixar.UsdShadeMaterial

public extension UsdShade
{
  /// A Material provides a container into which multiple "render contexts" can add data that defines
  /// a "shading material" for a renderer. Typically this consists of one or more UsdShadeOutput
  /// properties connected to outputs of nested Shader prims - though a context/client is free to add
  /// any data that is suitable. We strongly advise that all contexts adopt the convention that all
  /// properties be prefixed with a namespace that identifies the context e.g. "token
  /// outputs:ri:surface.connect = </MyselfMaterial/previewSurface.outputs:surface".
  typealias Material = UsdShadeMaterial
}

private enum UsdShadeMaterialKeys
{
  static let outputs_surface = Usd.Property<Tf.Token?>("outputs:surface", .token, nil)
  static let outputs_displacement = Usd.Property<Tf.Token?>("outputs:displacement", .token, nil)
  static let outputs_volume = Usd.Property<Tf.Token?>("outputs:volume", .token, nil)
}

extension UsdShade.Material: UsdShade.NodeGraphSchema, Usd.ConcreteSchema, Usd.Namespaces.HasOutputs
{
  public static let schemaType = Tf.Token("Material")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Outputs.Keys where Holder == UsdShade.Material
{
  /// Represents the universal "surface" output terminal of a material.
  var surface: Usd.Property<Tf.Token?>
  {
    UsdShadeMaterialKeys.outputs_surface
  }

  /// Represents the universal "displacement" output terminal of a material.
  var displacement: Usd.Property<Tf.Token?>
  {
    UsdShadeMaterialKeys.outputs_displacement
  }

  /// Represents the universal "volume" output terminal of a material.
  var volume: Usd.Property<Tf.Token?>
  {
    UsdShadeMaterialKeys.outputs_volume
  }
}

/* ----- Shader. ----- */

public typealias UsdShadeShader = Pixar.UsdShadeShader

public extension UsdShade
{
  /// Base class for all USD shaders. Shaders are the building blocks of shading networks. While
  /// UsdShadeShader objects are not target specific, each renderer or application target may derive
  /// its own renderer-specific shader object types from this base, if needed.
  typealias Shader = UsdShadeShader
}

extension UsdShade.Shader: UsdShade.NodeDefAPISchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("Shader")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- NodeDefAPI. ----- */

public typealias UsdShadeNodeDefAPI = Pixar.UsdShadeNodeDefAPI

public extension UsdShade
{
  /// UsdShadeNodeDefAPI is an API schema that provides attributes for a prim to select a
  /// corresponding Shader Node Definition ("Sdr Node"), as well as to look up a runtime entry for
  /// that shader node in the form of an SdrShaderNode.
  typealias NodeDefAPI = UsdShadeNodeDefAPI

  /// What ``NodeDefAPI`` shares with the schemas that build on it.
  protocol NodeDefAPISchema: Usd.Schema, Usd.Namespaces.HasInfo
  {}
}

public extension UsdShade.NodeDefAPI
{
  /// The values the schema allows for `info:implementationSource`.
  struct ImplementationSource: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let id = Self("id")
    public static let sourceAsset = Self("sourceAsset")
    public static let sourceCode = Self("sourceCode")

    public static let allCases: [Self] = [.id, .sourceAsset, .sourceCode]
  }
}

private enum UsdShadeNodeDefAPIKeys
{
  static let info_implementationSource = Usd.UniformProperty<UsdShade.NodeDefAPI.ImplementationSource>("info:implementationSource", .token, .id)
  static let info_id = Usd.UniformProperty<Tf.Token?>("info:id", .token, nil)
}

extension UsdShade.NodeDefAPI: UsdShade.NodeDefAPISchema, Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("NodeDefAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdShade.NodeDefAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Info.Keys where Holder: UsdShade.NodeDefAPISchema
{
  /// Specifies the attribute that should be consulted to get the shader's implementation or its
  /// source code.
  var implementationSource: Usd.UniformProperty<UsdShade.NodeDefAPI.ImplementationSource>
  {
    UsdShadeNodeDefAPIKeys.info_implementationSource
  }

  /// The id is an identifier for the type or purpose of the shader. E.g.: Texture or FractalFloat.
  /// The use of this id will depend on the render context: some will turn it into an actual shader
  /// path, some will use it to generate shader source code dynamically.
  var id: Usd.UniformProperty<Tf.Token?>
  {
    UsdShadeNodeDefAPIKeys.info_id
  }
}

/* ----- ConnectableAPI. ----- */

public typealias UsdShadeConnectableAPI = Pixar.UsdShadeConnectableAPI

public extension UsdShade
{
  /// UsdShadeConnectableAPI is an API schema that provides a common interface for creating outputs
  /// and making connections between shading parameters and outputs. The interface is common to all
  /// UsdShade schemas that support Inputs and Outputs, which currently includes UsdShadeShader,
  /// UsdShadeNodeGraph, and UsdShadeMaterial .
  typealias ConnectableAPI = UsdShadeConnectableAPI
}

extension UsdShade.ConnectableAPI: Usd.APISchema
{
  public static let schemaType = Tf.Token("ConnectableAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- MaterialBindingAPI. ----- */

public typealias UsdShadeMaterialBindingAPI = Pixar.UsdShadeMaterialBindingAPI

public extension UsdShade
{
  /// UsdShadeMaterialBindingAPI is an API schema that provides an interface for binding materials to
  /// prims or collections of prims (represented by UsdCollectionAPI objects).
  typealias MaterialBindingAPI = UsdShadeMaterialBindingAPI
}

extension UsdShade.MaterialBindingAPI: Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("MaterialBindingAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdShade.MaterialBindingAPI
  {
    Apply(prim)
  }
}

/* ----- CoordSysAPI. ----- */

public typealias UsdShadeCoordSysAPI = Pixar.UsdShadeCoordSysAPI

public extension UsdShade
{
  /// UsdShadeCoordSysAPI provides a way to designate, name, and discover coordinate systems.
  typealias CoordSysAPI = UsdShadeCoordSysAPI
}

private enum UsdShadeCoordSysAPIKeys
{
  static let binding = Usd.RelationshipKey(name: "coordSys:__INSTANCE_NAME__:binding")
}

extension UsdShade.CoordSysAPI: Usd.MultipleApplySchema
{
  public static let schemaType = Tf.Token("CoordSysAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdShade.CoordSysAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == UsdShade.CoordSysAPI
{
  /// Prim binding expressing the appropriate coordinate systems.
  var binding: Usd.RelationshipKey
  {
    UsdShadeCoordSysAPIKeys.binding
  }
}
