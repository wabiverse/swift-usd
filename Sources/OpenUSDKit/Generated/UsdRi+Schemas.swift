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

#if canImport(UsdRi)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdRi
  import Vt
#else
  import OpenUSD
#endif

/* ----- StatementsAPI. ----- */

public typealias UsdRiStatementsAPI = Pixar.UsdRiStatementsAPI

public extension UsdRi
{
  /// Container namespace schema for all renderman statements.
  typealias StatementsAPI = UsdRiStatementsAPI
}

extension UsdRi.StatementsAPI: Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("StatementsAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdRi.StatementsAPI
  {
    Apply(prim)
  }
}

/* ----- RiMaterialAPI. ----- */

public typealias UsdRiMaterialAPI = Pixar.UsdRiMaterialAPI

public extension UsdRi
{
  /// Materials should use UsdShadeMaterial instead. This schema will be removed in a future release.
  typealias MaterialAPI = UsdRiMaterialAPI
}

private enum UsdRiMaterialAPIKeys
{
  static let outputs_ri_surface = Usd.Property<Tf.Token?>("outputs:ri:surface", .token, nil)
  static let outputs_ri_displacement = Usd.Property<Tf.Token?>("outputs:ri:displacement", .token, nil)
  static let outputs_ri_volume = Usd.Property<Tf.Token?>("outputs:ri:volume", .token, nil)
}

extension UsdRi.MaterialAPI: Usd.SingleApplySchema, Usd.Namespaces.HasOutputsRi
{
  public static let schemaType = Tf.Token("RiMaterialAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdRi.MaterialAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Outputs.Ri.Keys where Holder == UsdRi.MaterialAPI
{
  var surface: Usd.Property<Tf.Token?>
  {
    UsdRiMaterialAPIKeys.outputs_ri_surface
  }

  var displacement: Usd.Property<Tf.Token?>
  {
    UsdRiMaterialAPIKeys.outputs_ri_displacement
  }

  var volume: Usd.Property<Tf.Token?>
  {
    UsdRiMaterialAPIKeys.outputs_ri_volume
  }
}

/* ----- RiSplineAPI. ----- */

public typealias UsdRiSplineAPI = Pixar.UsdRiSplineAPI

public extension UsdRi
{
  /// This API schema will be removed in a future release.
  typealias SplineAPI = UsdRiSplineAPI
}

extension UsdRi.SplineAPI: Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("RiSplineAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdRi.SplineAPI
  {
    Apply(prim)
  }
}
