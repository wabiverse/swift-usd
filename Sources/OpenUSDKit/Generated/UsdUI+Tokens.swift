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

#if canImport(UsdUI)
  import UsdUI
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdUITokensType()
}

public extension UsdUI
{
  /// The words the UsdUI library uses, the names of properties are on the schemas, like `UsdUI.NodeGraphNodeAPI.names.ui.nodegraph.node.pos`.
  enum Tokens: CaseIterable
  {
    case accessibility
    case closed
    case default_
    case description
    case high
    case label
    case low
    case minimized
    case open
    case priority
    case standard
    case accessibilityAPI
    case backdrop
    case nodeGraphNodeAPI
    case sceneGraphPrimAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .accessibility: StaticData.shared.tokens.accessibility
        case .closed: StaticData.shared.tokens.closed
        case .default_: StaticData.shared.tokens.default_
        case .description: StaticData.shared.tokens.description
        case .high: StaticData.shared.tokens.high
        case .label: StaticData.shared.tokens.label
        case .low: StaticData.shared.tokens.low
        case .minimized: StaticData.shared.tokens.minimized
        case .open: StaticData.shared.tokens.open
        case .priority: StaticData.shared.tokens.priority
        case .standard: StaticData.shared.tokens.standard
        case .accessibilityAPI: StaticData.shared.tokens.AccessibilityAPI
        case .backdrop: StaticData.shared.tokens.Backdrop
        case .nodeGraphNodeAPI: StaticData.shared.tokens.NodeGraphNodeAPI
        case .sceneGraphPrimAPI: StaticData.shared.tokens.SceneGraphPrimAPI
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
  nonisolated(unsafe) static let accessibility = UsdUI.Tokens.accessibility.token
  nonisolated(unsafe) static let description = UsdUI.Tokens.description.token
  nonisolated(unsafe) static let high = UsdUI.Tokens.high.token
  nonisolated(unsafe) static let label = UsdUI.Tokens.label.token
  nonisolated(unsafe) static let low = UsdUI.Tokens.low.token
  nonisolated(unsafe) static let minimized = UsdUI.Tokens.minimized.token
  nonisolated(unsafe) static let priority = UsdUI.Tokens.priority.token
  nonisolated(unsafe) static let standard = UsdUI.Tokens.standard.token
  nonisolated(unsafe) static let accessibilityAPI = UsdUI.Tokens.accessibilityAPI.token
  nonisolated(unsafe) static let backdrop = UsdUI.Tokens.backdrop.token
  nonisolated(unsafe) static let nodeGraphNodeAPI = UsdUI.Tokens.nodeGraphNodeAPI.token
  nonisolated(unsafe) static let sceneGraphPrimAPI = UsdUI.Tokens.sceneGraphPrimAPI.token
}
