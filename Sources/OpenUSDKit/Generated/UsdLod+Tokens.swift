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

#if canImport(UsdLod)
  import UsdLod
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdLodTokensType()
}

public extension UsdLod
{
  /// The words the UsdLod library uses, the names of properties are on the schemas, like `UsdLod.RootAPI.names.lod.default.index`.
  enum Tokens: CaseIterable
  {
    case allLOD
    case audio
    case blendThresholds
    case boundingVolume
    case center
    case extent
    case imaging
    case indexedLOD
    case inherited
    case noLOD
    case noOverride
    case physics
    case projectedExtent
    case projectedSphere
    case projectionMethod
    case thresholds
    case lodDistanceHeuristic
    case lodHeuristic
    case lodOverrideAPI
    case lodRootAPI
    case lodScreenSizeHeuristic

    public var token: Tf.Token
    {
      switch self
      {
        case .allLOD: StaticData.shared.tokens.allLOD
        case .audio: StaticData.shared.tokens.audio
        case .blendThresholds: StaticData.shared.tokens.blendThresholds
        case .boundingVolume: StaticData.shared.tokens.boundingVolume
        case .center: StaticData.shared.tokens.center
        case .extent: StaticData.shared.tokens.extent
        case .imaging: StaticData.shared.tokens.imaging
        case .indexedLOD: StaticData.shared.tokens.indexedLOD
        case .inherited: StaticData.shared.tokens.inherited
        case .noLOD: StaticData.shared.tokens.noLOD
        case .noOverride: StaticData.shared.tokens.noOverride
        case .physics: StaticData.shared.tokens.physics
        case .projectedExtent: StaticData.shared.tokens.projectedExtent
        case .projectedSphere: StaticData.shared.tokens.projectedSphere
        case .projectionMethod: StaticData.shared.tokens.projectionMethod
        case .thresholds: StaticData.shared.tokens.thresholds
        case .lodDistanceHeuristic: StaticData.shared.tokens.LODDistanceHeuristic
        case .lodHeuristic: StaticData.shared.tokens.LODHeuristic
        case .lodOverrideAPI: StaticData.shared.tokens.LODOverrideAPI
        case .lodRootAPI: StaticData.shared.tokens.LODRootAPI
        case .lodScreenSizeHeuristic: StaticData.shared.tokens.LODScreenSizeHeuristic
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
  nonisolated(unsafe) static let allLOD = UsdLod.Tokens.allLOD.token
  nonisolated(unsafe) static let audio = UsdLod.Tokens.audio.token
  nonisolated(unsafe) static let blendThresholds = UsdLod.Tokens.blendThresholds.token
  nonisolated(unsafe) static let boundingVolume = UsdLod.Tokens.boundingVolume.token
  nonisolated(unsafe) static let center = UsdLod.Tokens.center.token
  nonisolated(unsafe) static let imaging = UsdLod.Tokens.imaging.token
  nonisolated(unsafe) static let indexedLOD = UsdLod.Tokens.indexedLOD.token
  nonisolated(unsafe) static let noLOD = UsdLod.Tokens.noLOD.token
  nonisolated(unsafe) static let noOverride = UsdLod.Tokens.noOverride.token
  nonisolated(unsafe) static let physics = UsdLod.Tokens.physics.token
  nonisolated(unsafe) static let projectedExtent = UsdLod.Tokens.projectedExtent.token
  nonisolated(unsafe) static let projectedSphere = UsdLod.Tokens.projectedSphere.token
  nonisolated(unsafe) static let projectionMethod = UsdLod.Tokens.projectionMethod.token
  nonisolated(unsafe) static let thresholds = UsdLod.Tokens.thresholds.token
  nonisolated(unsafe) static let lodDistanceHeuristic = UsdLod.Tokens.lodDistanceHeuristic.token
  nonisolated(unsafe) static let lodHeuristic = UsdLod.Tokens.lodHeuristic.token
  nonisolated(unsafe) static let lodOverrideAPI = UsdLod.Tokens.lodOverrideAPI.token
  nonisolated(unsafe) static let lodRootAPI = UsdLod.Tokens.lodRootAPI.token
  nonisolated(unsafe) static let lodScreenSizeHeuristic = UsdLod.Tokens.lodScreenSizeHeuristic.token
}
