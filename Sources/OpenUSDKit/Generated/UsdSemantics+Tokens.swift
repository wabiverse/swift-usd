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
  import UsdSemantics
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdSemanticsTokensType()
}

public extension UsdSemantics
{
  /// The words the UsdSemantics library uses, the names of properties are on the schemas, like `UsdSemantics.LabelsAPI.names.labels`.
  enum Tokens: CaseIterable
  {
    case semanticsLabelsAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .semanticsLabelsAPI: StaticData.shared.tokens.SemanticsLabelsAPI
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
  nonisolated(unsafe) static let semanticsLabelsAPI = UsdSemantics.Tokens.semanticsLabelsAPI.token
}
