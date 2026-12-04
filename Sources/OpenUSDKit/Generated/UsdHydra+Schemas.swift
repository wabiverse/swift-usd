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

#if canImport(UsdHydra)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdHydra
  import Vt
#else
  import OpenUSD
#endif

/* ----- HydraGenerativeProceduralAPI. ----- */

public typealias UsdHydraGenerativeProceduralAPI = Pixar.UsdHydraGenerativeProceduralAPI

public extension UsdHydra
{
  /// This API extends and configures the core UsdProcGenerativeProcedural schema defined within
  /// usdProc for use with hydra generative procedurals as defined within hdGp.
  typealias GenerativeProceduralAPI = UsdHydraGenerativeProceduralAPI
}

private enum UsdHydraGenerativeProceduralAPIKeys
{
  static let primvars_hdGp_proceduralType = Usd.Property<Tf.Token?>("primvars:hdGp:proceduralType", .token, nil)
  static let proceduralSystem = Usd.Property<Tf.Token>("proceduralSystem", .token, Tf.Token("hydraGenerativeProcedural"))
}

extension UsdHydra.GenerativeProceduralAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPrimvarsHdGp
{
  public static let schemaType = Tf.Token("HydraGenerativeProceduralAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdHydra.GenerativeProceduralAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Keys where Holder == UsdHydra.GenerativeProceduralAPI
{
  /// This value should correspond to a configured instance of
  /// HdGpGenerativeProceduralResolvingSceneIndex which will evaluate the procedural. The default
  /// value of "hydraGenerativeProcedural" matches the equivalent default of
  /// HdGpGenerativeProceduralResolvingSceneIndex. Multiple instances of the scene index can be used
  /// to determine where within a scene index chain a given procedural will be evaluated.
  var proceduralSystem: Usd.Property<Tf.Token>
  {
    UsdHydraGenerativeProceduralAPIKeys.proceduralSystem
  }
}

public extension Usd.Properties.Primvars.HdGp.Keys where Holder == UsdHydra.GenerativeProceduralAPI
{
  /// The registered name of a HdGpGenerativeProceduralPlugin to be executed.
  var proceduralType: Usd.Property<Tf.Token?>
  {
    UsdHydraGenerativeProceduralAPIKeys.primvars_hdGp_proceduralType
  }
}

/* ----- HydraRenderPassAPI. ----- */

public typealias UsdHydraRenderPassAPI = Pixar.UsdHydraRenderPassAPI

public extension UsdHydra
{
  /// Provides Hydra-specific properties for UsdRenderPass.
  typealias RenderPassAPI = UsdHydraRenderPassAPI
}

private enum UsdHydraRenderPassAPIKeys
{
  static let hydra_rendererName = Usd.UniformProperty<Tf.Token?>("hydra:rendererName", .token, nil)
}

extension UsdHydra.RenderPassAPI: Usd.SingleApplySchema, Usd.Namespaces.HasHydra
{
  public static let schemaType = Tf.Token("HydraRenderPassAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdHydra.RenderPassAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Hydra.Keys where Holder == UsdHydra.RenderPassAPI
{
  /// The name of the Hydra renderer to use if the user does not otherwise specify one to the
  /// application. Applications typically allow the user to specify a session renderer to use, such as
  /// by the --renderer argument to usdrecord; this attribute provides a way to specify renderer
  /// selection in a USD-based pipeline.
  var rendererName: Usd.UniformProperty<Tf.Token?>
  {
    UsdHydraRenderPassAPIKeys.hydra_rendererName
  }
}

/* ----- HydraPrimAPI. ----- */

public typealias UsdHydraPrimAPI = Pixar.UsdHydraPrimAPI

public extension UsdHydra
{
  /// Provides Hydra-specific prim settings.
  typealias PrimAPI = UsdHydraPrimAPI
}

private enum UsdHydraPrimAPIKeys
{
  static let hydra_expandInstances = Usd.UniformProperty<Bool>("hydra:expandInstances", .bool, false)
}

extension UsdHydra.PrimAPI: Usd.SingleApplySchema, Usd.Namespaces.HasHydra
{
  public static let schemaType = Tf.Token("HydraPrimAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdHydra.PrimAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Hydra.Keys where Holder == UsdHydra.PrimAPI
{
  /// This property can be used to de-instance the Hydra scene index representation of prims that were
  /// otherwise instanceable in the USD scenegraph. If the USD prim was not instanceable, this has no
  /// effect.
  var expandInstances: Usd.UniformProperty<Bool>
  {
    UsdHydraPrimAPIKeys.hydra_expandInstances
  }
}
