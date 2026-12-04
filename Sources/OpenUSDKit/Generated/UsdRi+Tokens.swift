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
  import UsdRi
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdRiTokensType()
}

public extension UsdRi
{
  /// The words the UsdRi library uses, the names of properties are on the schemas, like `UsdRi.MaterialAPI.names.outputs.ri.surface`.
  enum Tokens: CaseIterable
  {
    case bspline
    case cameraVisibility
    case catmullRom
    case constant
    case interpolation
    case linear
    case matte
    case positions
    case renderContext
    case spline
    case values
    case riMaterialAPI
    case riSplineAPI
    case statementsAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .bspline: StaticData.shared.tokens.bspline
        case .cameraVisibility: StaticData.shared.tokens.cameraVisibility
        case .catmullRom: StaticData.shared.tokens.catmullRom
        case .constant: StaticData.shared.tokens.constant
        case .interpolation: StaticData.shared.tokens.interpolation
        case .linear: StaticData.shared.tokens.linear
        case .matte: StaticData.shared.tokens.matte
        case .positions: StaticData.shared.tokens.positions
        case .renderContext: StaticData.shared.tokens.renderContext
        case .spline: StaticData.shared.tokens.spline
        case .values: StaticData.shared.tokens.values
        case .riMaterialAPI: StaticData.shared.tokens.RiMaterialAPI
        case .riSplineAPI: StaticData.shared.tokens.RiSplineAPI
        case .statementsAPI: StaticData.shared.tokens.StatementsAPI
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
  nonisolated(unsafe) static let cameraVisibility = UsdRi.Tokens.cameraVisibility.token
  nonisolated(unsafe) static let matte = UsdRi.Tokens.matte.token
  nonisolated(unsafe) static let spline = UsdRi.Tokens.spline.token
  nonisolated(unsafe) static let values = UsdRi.Tokens.values.token
  nonisolated(unsafe) static let riMaterialAPI = UsdRi.Tokens.riMaterialAPI.token
  nonisolated(unsafe) static let riSplineAPI = UsdRi.Tokens.riSplineAPI.token
  nonisolated(unsafe) static let statementsAPI = UsdRi.Tokens.statementsAPI.token
}
