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

#if canImport(UsdSemantics)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdSemantics
  import Vt
#else
  import OpenUSD
#endif

/* ----- SemanticsLabelsAPI. ----- */

public typealias UsdSemanticsLabelsAPI = Pixar.UsdSemanticsLabelsAPI

public extension UsdSemantics
{
  /// Application of labels for a prim for a taxonomy specified by the schema's instance name.
  typealias LabelsAPI = UsdSemanticsLabelsAPI
}

private enum UsdSemanticsLabelsAPIKeys
{
  static let labels = Usd.Property<Vt.TokenArray>("semantics:labels:__INSTANCE_NAME__", .tokenArray, [])
}

extension UsdSemantics.LabelsAPI: Usd.MultipleApplySchema
{
  public static let schemaType = Tf.Token("SemanticsLabelsAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdSemantics.LabelsAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == UsdSemantics.LabelsAPI
{
  /// Array of labels specified directly at this prim.
  var labels: Usd.Property<Vt.TokenArray>
  {
    UsdSemanticsLabelsAPIKeys.labels
  }
}
