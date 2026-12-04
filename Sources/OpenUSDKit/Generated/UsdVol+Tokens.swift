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

#if canImport(UsdVol)
  import UsdVol
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdVolTokensType()
}

public extension UsdVol
{
  /// The words the UsdVol library uses, the names of properties are on the schemas, like `UsdVol.ParticleFieldSphericalHarmonicsAttributeAPI.names.radiance.sphericalHarmonicsDegree`.
  enum Tokens: CaseIterable
  {
    case bool_
    case cameraDistance
    case color
    case double2
    case double3
    case double_
    case field
    case fieldClass
    case fieldDataType
    case fieldIndex
    case fieldName
    case fieldPurpose
    case filePath
    case float2
    case float3
    case float_
    case fogVolume
    case half
    case half2
    case half3
    case int2
    case int3
    case int64
    case int_
    case levelSet
    case mask
    case matrix3d
    case matrix4d
    case none_
    case normal
    case opacities
    case opacitiesh
    case orientations
    case orientationsh
    case perspective
    case point
    case positions
    case positionsh
    case projectionModeHint
    case quatd
    case rayHitDistance
    case scales
    case scalesh
    case sortingModeHint
    case staggered
    case string
    case tangential
    case uint
    case unknown
    case vector
    case vectorDataRoleHint
    case zDepth
    case field3DAsset
    case fieldAsset
    case fieldBase
    case openVDBAsset
    case particleField
    case particleField3DGaussianSplat
    case particleFieldKernelBaseAPI
    case particleFieldKernelConstantSurfletAPI
    case particleFieldKernelGaussianEllipsoidAPI
    case particleFieldKernelGaussianSurfletAPI
    case particleFieldOpacityAttributeAPI
    case particleFieldOrientationAttributeAPI
    case particleFieldPositionAttributeAPI
    case particleFieldPositionBaseAPI
    case particleFieldRadianceBaseAPI
    case particleFieldScaleAttributeAPI
    case particleFieldSphericalHarmonicsAttributeAPI
    case volume
    case volumeFieldAsset
    case volumeFieldBase

    public var token: Tf.Token
    {
      switch self
      {
        case .bool_: StaticData.shared.tokens.bool_
        case .cameraDistance: StaticData.shared.tokens.cameraDistance
        case .color: StaticData.shared.tokens.Color
        case .double2: StaticData.shared.tokens.double2
        case .double3: StaticData.shared.tokens.double3
        case .double_: StaticData.shared.tokens.double_
        case .field: StaticData.shared.tokens.field
        case .fieldClass: StaticData.shared.tokens.fieldClass
        case .fieldDataType: StaticData.shared.tokens.fieldDataType
        case .fieldIndex: StaticData.shared.tokens.fieldIndex
        case .fieldName: StaticData.shared.tokens.fieldName
        case .fieldPurpose: StaticData.shared.tokens.fieldPurpose
        case .filePath: StaticData.shared.tokens.filePath
        case .float2: StaticData.shared.tokens.float2
        case .float3: StaticData.shared.tokens.float3
        case .float_: StaticData.shared.tokens.float_
        case .fogVolume: StaticData.shared.tokens.fogVolume
        case .half: StaticData.shared.tokens.half
        case .half2: StaticData.shared.tokens.half2
        case .half3: StaticData.shared.tokens.half3
        case .int2: StaticData.shared.tokens.int2
        case .int3: StaticData.shared.tokens.int3
        case .int64: StaticData.shared.tokens.int64
        case .int_: StaticData.shared.tokens.int_
        case .levelSet: StaticData.shared.tokens.levelSet
        case .mask: StaticData.shared.tokens.mask
        case .matrix3d: StaticData.shared.tokens.matrix3d
        case .matrix4d: StaticData.shared.tokens.matrix4d
        case .none_: StaticData.shared.tokens.None_
        case .normal: StaticData.shared.tokens.Normal
        case .opacities: StaticData.shared.tokens.opacities
        case .opacitiesh: StaticData.shared.tokens.opacitiesh
        case .orientations: StaticData.shared.tokens.orientations
        case .orientationsh: StaticData.shared.tokens.orientationsh
        case .perspective: StaticData.shared.tokens.perspective
        case .point: StaticData.shared.tokens.Point
        case .positions: StaticData.shared.tokens.positions
        case .positionsh: StaticData.shared.tokens.positionsh
        case .projectionModeHint: StaticData.shared.tokens.projectionModeHint
        case .quatd: StaticData.shared.tokens.quatd
        case .rayHitDistance: StaticData.shared.tokens.rayHitDistance
        case .scales: StaticData.shared.tokens.scales
        case .scalesh: StaticData.shared.tokens.scalesh
        case .sortingModeHint: StaticData.shared.tokens.sortingModeHint
        case .staggered: StaticData.shared.tokens.staggered
        case .string: StaticData.shared.tokens.string
        case .tangential: StaticData.shared.tokens.tangential
        case .uint: StaticData.shared.tokens.uint
        case .unknown: StaticData.shared.tokens.unknown
        case .vector: StaticData.shared.tokens.Vector
        case .vectorDataRoleHint: StaticData.shared.tokens.vectorDataRoleHint
        case .zDepth: StaticData.shared.tokens.zDepth
        case .field3DAsset: StaticData.shared.tokens.Field3DAsset
        case .fieldAsset: StaticData.shared.tokens.FieldAsset
        case .fieldBase: StaticData.shared.tokens.FieldBase
        case .openVDBAsset: StaticData.shared.tokens.OpenVDBAsset
        case .particleField: StaticData.shared.tokens.ParticleField
        case .particleField3DGaussianSplat: StaticData.shared.tokens.ParticleField3DGaussianSplat
        case .particleFieldKernelBaseAPI: StaticData.shared.tokens.ParticleFieldKernelBaseAPI
        case .particleFieldKernelConstantSurfletAPI: StaticData.shared.tokens.ParticleFieldKernelConstantSurfletAPI
        case .particleFieldKernelGaussianEllipsoidAPI: StaticData.shared.tokens.ParticleFieldKernelGaussianEllipsoidAPI
        case .particleFieldKernelGaussianSurfletAPI: StaticData.shared.tokens.ParticleFieldKernelGaussianSurfletAPI
        case .particleFieldOpacityAttributeAPI: StaticData.shared.tokens.ParticleFieldOpacityAttributeAPI
        case .particleFieldOrientationAttributeAPI: StaticData.shared.tokens.ParticleFieldOrientationAttributeAPI
        case .particleFieldPositionAttributeAPI: StaticData.shared.tokens.ParticleFieldPositionAttributeAPI
        case .particleFieldPositionBaseAPI: StaticData.shared.tokens.ParticleFieldPositionBaseAPI
        case .particleFieldRadianceBaseAPI: StaticData.shared.tokens.ParticleFieldRadianceBaseAPI
        case .particleFieldScaleAttributeAPI: StaticData.shared.tokens.ParticleFieldScaleAttributeAPI
        case .particleFieldSphericalHarmonicsAttributeAPI: StaticData.shared.tokens.ParticleFieldSphericalHarmonicsAttributeAPI
        case .volume: StaticData.shared.tokens.Volume
        case .volumeFieldAsset: StaticData.shared.tokens.VolumeFieldAsset
        case .volumeFieldBase: StaticData.shared.tokens.VolumeFieldBase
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
  nonisolated(unsafe) static let cameraDistance = UsdVol.Tokens.cameraDistance.token
  nonisolated(unsafe) static let color = UsdVol.Tokens.color.token
  nonisolated(unsafe) static let double2 = UsdVol.Tokens.double2.token
  nonisolated(unsafe) static let double3 = UsdVol.Tokens.double3.token
  nonisolated(unsafe) static let field = UsdVol.Tokens.field.token
  nonisolated(unsafe) static let fieldClass = UsdVol.Tokens.fieldClass.token
  nonisolated(unsafe) static let fieldDataType = UsdVol.Tokens.fieldDataType.token
  nonisolated(unsafe) static let fieldIndex = UsdVol.Tokens.fieldIndex.token
  nonisolated(unsafe) static let fieldName = UsdVol.Tokens.fieldName.token
  nonisolated(unsafe) static let fieldPurpose = UsdVol.Tokens.fieldPurpose.token
  nonisolated(unsafe) static let float2 = UsdVol.Tokens.float2.token
  nonisolated(unsafe) static let float3 = UsdVol.Tokens.float3.token
  nonisolated(unsafe) static let fogVolume = UsdVol.Tokens.fogVolume.token
  nonisolated(unsafe) static let half = UsdVol.Tokens.half.token
  nonisolated(unsafe) static let half2 = UsdVol.Tokens.half2.token
  nonisolated(unsafe) static let half3 = UsdVol.Tokens.half3.token
  nonisolated(unsafe) static let int2 = UsdVol.Tokens.int2.token
  nonisolated(unsafe) static let int3 = UsdVol.Tokens.int3.token
  nonisolated(unsafe) static let int64 = UsdVol.Tokens.int64.token
  nonisolated(unsafe) static let levelSet = UsdVol.Tokens.levelSet.token
  nonisolated(unsafe) static let mask = UsdVol.Tokens.mask.token
  nonisolated(unsafe) static let matrix3d = UsdVol.Tokens.matrix3d.token
  nonisolated(unsafe) static let matrix4d = UsdVol.Tokens.matrix4d.token
  nonisolated(unsafe) static let normal = UsdVol.Tokens.normal.token
  nonisolated(unsafe) static let opacities = UsdVol.Tokens.opacities.token
  nonisolated(unsafe) static let opacitiesh = UsdVol.Tokens.opacitiesh.token
  nonisolated(unsafe) static let orientationsh = UsdVol.Tokens.orientationsh.token
  nonisolated(unsafe) static let positionsh = UsdVol.Tokens.positionsh.token
  nonisolated(unsafe) static let projectionModeHint = UsdVol.Tokens.projectionModeHint.token
  nonisolated(unsafe) static let quatd = UsdVol.Tokens.quatd.token
  nonisolated(unsafe) static let rayHitDistance = UsdVol.Tokens.rayHitDistance.token
  nonisolated(unsafe) static let scalesh = UsdVol.Tokens.scalesh.token
  nonisolated(unsafe) static let sortingModeHint = UsdVol.Tokens.sortingModeHint.token
  nonisolated(unsafe) static let staggered = UsdVol.Tokens.staggered.token
  nonisolated(unsafe) static let string = UsdVol.Tokens.string.token
  nonisolated(unsafe) static let tangential = UsdVol.Tokens.tangential.token
  nonisolated(unsafe) static let uint = UsdVol.Tokens.uint.token
  nonisolated(unsafe) static let unknown = UsdVol.Tokens.unknown.token
  nonisolated(unsafe) static let vector = UsdVol.Tokens.vector.token
  nonisolated(unsafe) static let vectorDataRoleHint = UsdVol.Tokens.vectorDataRoleHint.token
  nonisolated(unsafe) static let zDepth = UsdVol.Tokens.zDepth.token
  nonisolated(unsafe) static let field3DAsset = UsdVol.Tokens.field3DAsset.token
  nonisolated(unsafe) static let fieldAsset = UsdVol.Tokens.fieldAsset.token
  nonisolated(unsafe) static let fieldBase = UsdVol.Tokens.fieldBase.token
  nonisolated(unsafe) static let openVDBAsset = UsdVol.Tokens.openVDBAsset.token
  nonisolated(unsafe) static let particleField = UsdVol.Tokens.particleField.token
  nonisolated(unsafe) static let particleField3DGaussianSplat = UsdVol.Tokens.particleField3DGaussianSplat.token
  nonisolated(unsafe) static let particleFieldKernelBaseAPI = UsdVol.Tokens.particleFieldKernelBaseAPI.token
  nonisolated(unsafe) static let particleFieldKernelConstantSurfletAPI = UsdVol.Tokens.particleFieldKernelConstantSurfletAPI.token
  nonisolated(unsafe) static let particleFieldKernelGaussianEllipsoidAPI = UsdVol.Tokens.particleFieldKernelGaussianEllipsoidAPI.token
  nonisolated(unsafe) static let particleFieldKernelGaussianSurfletAPI = UsdVol.Tokens.particleFieldKernelGaussianSurfletAPI.token
  nonisolated(unsafe) static let particleFieldOpacityAttributeAPI = UsdVol.Tokens.particleFieldOpacityAttributeAPI.token
  nonisolated(unsafe) static let particleFieldOrientationAttributeAPI = UsdVol.Tokens.particleFieldOrientationAttributeAPI.token
  nonisolated(unsafe) static let particleFieldPositionAttributeAPI = UsdVol.Tokens.particleFieldPositionAttributeAPI.token
  nonisolated(unsafe) static let particleFieldPositionBaseAPI = UsdVol.Tokens.particleFieldPositionBaseAPI.token
  nonisolated(unsafe) static let particleFieldRadianceBaseAPI = UsdVol.Tokens.particleFieldRadianceBaseAPI.token
  nonisolated(unsafe) static let particleFieldScaleAttributeAPI = UsdVol.Tokens.particleFieldScaleAttributeAPI.token
  nonisolated(unsafe) static let particleFieldSphericalHarmonicsAttributeAPI = UsdVol.Tokens.particleFieldSphericalHarmonicsAttributeAPI.token
  nonisolated(unsafe) static let volumeFieldAsset = UsdVol.Tokens.volumeFieldAsset.token
  nonisolated(unsafe) static let volumeFieldBase = UsdVol.Tokens.volumeFieldBase.token
}
