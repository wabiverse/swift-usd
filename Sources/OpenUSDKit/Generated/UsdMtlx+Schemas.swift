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

#if canImport(UsdMtlx)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdMtlx
  import Vt
#else
  import OpenUSD
#endif

/* ----- MaterialXConfigAPI. ----- */

public typealias UsdMtlxMaterialXConfigAPI = Pixar.UsdMtlxMaterialXConfigAPI

public extension UsdMtlx
{
  /// MaterialXConfigAPI is an API schema that provides an interface for storing information about the
  /// MaterialX environment.
  typealias MaterialXConfigAPI = UsdMtlxMaterialXConfigAPI
}

private enum UsdMtlxMaterialXConfigAPIKeys
{
  static let config_mtlx_version = Usd.Property<String>("config:mtlx:version", .string, "1.38")
}

extension UsdMtlx.MaterialXConfigAPI: Usd.SingleApplySchema, Usd.Namespaces.HasConfigMtlx
{
  public static let schemaType = Tf.Token("MaterialXConfigAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdMtlx.MaterialXConfigAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Config.Mtlx.Keys where Holder == UsdMtlx.MaterialXConfigAPI
{
  /// MaterialX library version that the data has been authored against. Defaults to 1.38 to allow
  /// correct verisoning of old files.
  var version: Usd.Property<String>
  {
    UsdMtlxMaterialXConfigAPIKeys.config_mtlx_version
  }
}
