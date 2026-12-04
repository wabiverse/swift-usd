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

#if canImport(UsdHydra)
  import UsdHydra
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdHydraTokensType()
}

public extension UsdHydra
{
  /// The words the UsdHydra library uses, the names of properties are on the schemas, like `UsdHydra.GenerativeProceduralAPI.names.primvars.hdGp.proceduralType`.
  enum Tokens: CaseIterable
  {
    case black
    case clamp
    case displayLookBxdf
    case faceIndex
    case faceOffset
    case frame
    case hwPrimvar_1
    case hwPtexTexture_1
    case hwUvTexture_1
    case hydraGenerativeProcedural
    case infoFilename
    case infoVarname
    case linear
    case linearMipmapLinear
    case linearMipmapNearest
    case magFilter
    case minFilter
    case mirror
    case nearest
    case nearestMipmapLinear
    case nearestMipmapNearest
    case proceduralSystem
    case `repeat`
    case textureMemory
    case useMetadata
    case uv
    case wrapS
    case wrapT
    case hydraGenerativeProceduralAPI
    case hydraPrimAPI
    case hydraRenderPassAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .black: StaticData.shared.tokens.black
        case .clamp: StaticData.shared.tokens.clamp
        case .displayLookBxdf: StaticData.shared.tokens.displayLookBxdf
        case .faceIndex: StaticData.shared.tokens.faceIndex
        case .faceOffset: StaticData.shared.tokens.faceOffset
        case .frame: StaticData.shared.tokens.frame
        case .hwPrimvar_1: StaticData.shared.tokens.HwPrimvar_1
        case .hwPtexTexture_1: StaticData.shared.tokens.HwPtexTexture_1
        case .hwUvTexture_1: StaticData.shared.tokens.HwUvTexture_1
        case .hydraGenerativeProcedural: StaticData.shared.tokens.hydraGenerativeProcedural
        case .infoFilename: StaticData.shared.tokens.infoFilename
        case .infoVarname: StaticData.shared.tokens.infoVarname
        case .linear: StaticData.shared.tokens.linear
        case .linearMipmapLinear: StaticData.shared.tokens.linearMipmapLinear
        case .linearMipmapNearest: StaticData.shared.tokens.linearMipmapNearest
        case .magFilter: StaticData.shared.tokens.magFilter
        case .minFilter: StaticData.shared.tokens.minFilter
        case .mirror: StaticData.shared.tokens.mirror
        case .nearest: StaticData.shared.tokens.nearest
        case .nearestMipmapLinear: StaticData.shared.tokens.nearestMipmapLinear
        case .nearestMipmapNearest: StaticData.shared.tokens.nearestMipmapNearest
        case .proceduralSystem: StaticData.shared.tokens.proceduralSystem
        case .repeat: StaticData.shared.tokens.`repeat`
        case .textureMemory: StaticData.shared.tokens.textureMemory
        case .useMetadata: StaticData.shared.tokens.useMetadata
        case .uv: StaticData.shared.tokens.uv
        case .wrapS: StaticData.shared.tokens.wrapS
        case .wrapT: StaticData.shared.tokens.wrapT
        case .hydraGenerativeProceduralAPI: StaticData.shared.tokens.HydraGenerativeProceduralAPI
        case .hydraPrimAPI: StaticData.shared.tokens.HydraPrimAPI
        case .hydraRenderPassAPI: StaticData.shared.tokens.HydraRenderPassAPI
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
  nonisolated(unsafe) static let black = UsdHydra.Tokens.black.token
  nonisolated(unsafe) static let clamp = UsdHydra.Tokens.clamp.token
  nonisolated(unsafe) static let faceIndex = UsdHydra.Tokens.faceIndex.token
  nonisolated(unsafe) static let faceOffset = UsdHydra.Tokens.faceOffset.token
  nonisolated(unsafe) static let frame = UsdHydra.Tokens.frame.token
  nonisolated(unsafe) static let hwPrimvar_1 = UsdHydra.Tokens.hwPrimvar_1.token
  nonisolated(unsafe) static let hwPtexTexture_1 = UsdHydra.Tokens.hwPtexTexture_1.token
  nonisolated(unsafe) static let hwUvTexture_1 = UsdHydra.Tokens.hwUvTexture_1.token
  nonisolated(unsafe) static let hydraGenerativeProcedural = UsdHydra.Tokens.hydraGenerativeProcedural.token
  nonisolated(unsafe) static let linearMipmapLinear = UsdHydra.Tokens.linearMipmapLinear.token
  nonisolated(unsafe) static let linearMipmapNearest = UsdHydra.Tokens.linearMipmapNearest.token
  nonisolated(unsafe) static let magFilter = UsdHydra.Tokens.magFilter.token
  nonisolated(unsafe) static let minFilter = UsdHydra.Tokens.minFilter.token
  nonisolated(unsafe) static let mirror = UsdHydra.Tokens.mirror.token
  nonisolated(unsafe) static let nearest = UsdHydra.Tokens.nearest.token
  nonisolated(unsafe) static let nearestMipmapLinear = UsdHydra.Tokens.nearestMipmapLinear.token
  nonisolated(unsafe) static let nearestMipmapNearest = UsdHydra.Tokens.nearestMipmapNearest.token
  nonisolated(unsafe) static let proceduralSystem = UsdHydra.Tokens.proceduralSystem.token
  nonisolated(unsafe) static let `repeat` = UsdHydra.Tokens.repeat.token
  nonisolated(unsafe) static let textureMemory = UsdHydra.Tokens.textureMemory.token
  nonisolated(unsafe) static let useMetadata = UsdHydra.Tokens.useMetadata.token
  nonisolated(unsafe) static let uv = UsdHydra.Tokens.uv.token
  nonisolated(unsafe) static let wrapS = UsdHydra.Tokens.wrapS.token
  nonisolated(unsafe) static let wrapT = UsdHydra.Tokens.wrapT.token
  nonisolated(unsafe) static let hydraGenerativeProceduralAPI = UsdHydra.Tokens.hydraGenerativeProceduralAPI.token
  nonisolated(unsafe) static let hydraPrimAPI = UsdHydra.Tokens.hydraPrimAPI.token
  nonisolated(unsafe) static let hydraRenderPassAPI = UsdHydra.Tokens.hydraRenderPassAPI.token
}
