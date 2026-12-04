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

#if canImport(UsdProc)
  import UsdProc
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdProcTokensType()
}

public extension UsdProc
{
  /// The words the UsdProc library uses, the names of properties are on the schemas, like `UsdProc.GenerativeProcedural.names.proceduralSystem`.
  enum Tokens: CaseIterable
  {
    case proceduralSystem
    case generativeProcedural

    public var token: Tf.Token
    {
      switch self
      {
        case .proceduralSystem: StaticData.shared.tokens.proceduralSystem
        case .generativeProcedural: StaticData.shared.tokens.GenerativeProcedural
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
  nonisolated(unsafe) static let generativeProcedural = UsdProc.Tokens.generativeProcedural.token
}
