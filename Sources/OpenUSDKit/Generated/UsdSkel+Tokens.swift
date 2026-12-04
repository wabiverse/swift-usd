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

#if canImport(UsdSkel)
  import UsdSkel
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdSkelTokensType()
}

public extension UsdSkel
{
  /// The words the UsdSkel library uses, the names of properties are on the schemas, like `UsdSkel.BindingAPI.names.primvars.skel.skinningMethod`.
  enum Tokens: CaseIterable
  {
    case bindTransforms
    case blendShapes
    case blendShapeWeights
    case classicLinear
    case dualQuaternion
    case jointNames
    case joints
    case normalOffsets
    case offsets
    case pointIndices
    case restTransforms
    case rotations
    case scales
    case translations
    case weight
    case blendShape
    case skelAnimation
    case skelBindingAPI
    case skeleton
    case skelRoot

    public var token: Tf.Token
    {
      switch self
      {
        case .bindTransforms: StaticData.shared.tokens.bindTransforms
        case .blendShapes: StaticData.shared.tokens.blendShapes
        case .blendShapeWeights: StaticData.shared.tokens.blendShapeWeights
        case .classicLinear: StaticData.shared.tokens.classicLinear
        case .dualQuaternion: StaticData.shared.tokens.dualQuaternion
        case .jointNames: StaticData.shared.tokens.jointNames
        case .joints: StaticData.shared.tokens.joints
        case .normalOffsets: StaticData.shared.tokens.normalOffsets
        case .offsets: StaticData.shared.tokens.offsets
        case .pointIndices: StaticData.shared.tokens.pointIndices
        case .restTransforms: StaticData.shared.tokens.restTransforms
        case .rotations: StaticData.shared.tokens.rotations
        case .scales: StaticData.shared.tokens.scales
        case .translations: StaticData.shared.tokens.translations
        case .weight: StaticData.shared.tokens.weight
        case .blendShape: StaticData.shared.tokens.BlendShape
        case .skelAnimation: StaticData.shared.tokens.SkelAnimation
        case .skelBindingAPI: StaticData.shared.tokens.SkelBindingAPI
        case .skeleton: StaticData.shared.tokens.Skeleton
        case .skelRoot: StaticData.shared.tokens.SkelRoot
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
  nonisolated(unsafe) static let bindTransforms = UsdSkel.Tokens.bindTransforms.token
  nonisolated(unsafe) static let blendShapes = UsdSkel.Tokens.blendShapes.token
  nonisolated(unsafe) static let blendShapeWeights = UsdSkel.Tokens.blendShapeWeights.token
  nonisolated(unsafe) static let classicLinear = UsdSkel.Tokens.classicLinear.token
  nonisolated(unsafe) static let dualQuaternion = UsdSkel.Tokens.dualQuaternion.token
  nonisolated(unsafe) static let jointNames = UsdSkel.Tokens.jointNames.token
  nonisolated(unsafe) static let joints = UsdSkel.Tokens.joints.token
  nonisolated(unsafe) static let normalOffsets = UsdSkel.Tokens.normalOffsets.token
  nonisolated(unsafe) static let offsets = UsdSkel.Tokens.offsets.token
  nonisolated(unsafe) static let pointIndices = UsdSkel.Tokens.pointIndices.token
  nonisolated(unsafe) static let restTransforms = UsdSkel.Tokens.restTransforms.token
  nonisolated(unsafe) static let rotations = UsdSkel.Tokens.rotations.token
  nonisolated(unsafe) static let translations = UsdSkel.Tokens.translations.token
  nonisolated(unsafe) static let weight = UsdSkel.Tokens.weight.token
  nonisolated(unsafe) static let blendShape = UsdSkel.Tokens.blendShape.token
  nonisolated(unsafe) static let skelAnimation = UsdSkel.Tokens.skelAnimation.token
  nonisolated(unsafe) static let skelBindingAPI = UsdSkel.Tokens.skelBindingAPI.token
  nonisolated(unsafe) static let skeleton = UsdSkel.Tokens.skeleton.token
  nonisolated(unsafe) static let skelRoot = UsdSkel.Tokens.skelRoot.token
}
