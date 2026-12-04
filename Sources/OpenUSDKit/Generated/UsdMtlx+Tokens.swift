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
  import UsdMtlx
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdMtlxTokensType()
}

public extension UsdMtlx
{
  /// The words the UsdMtlx library uses, the names of properties are on the schemas, like `UsdMtlx.MaterialXConfigAPI.names.config.mtlx.version`.
  enum Tokens: CaseIterable
  {
    case defaultOutputName
    case materialXConfigAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .defaultOutputName: StaticData.shared.tokens.DefaultOutputName
        case .materialXConfigAPI: StaticData.shared.tokens.MaterialXConfigAPI
      }
    }

    public func getToken() -> Tf.Token
    {
      token
    }
  }
}

public extension Tf.Token
{
  nonisolated(unsafe) static let materialXConfigAPI = UsdMtlx.Tokens.materialXConfigAPI.token
}
