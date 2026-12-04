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

#if canImport(UsdShade)
  import UsdShade
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdShadeTokensType()
}

public extension UsdShade
{
  /// The words the UsdShade library uses, the names of properties are on the schemas, like `UsdShade.Material.names.outputs.surface`.
  enum Tokens: CaseIterable
  {
    case allPurpose
    case bindMaterialAs
    case coordSys
    case displacement
    case fallbackStrength
    case full
    case id
    case inputs
    case interfaceOnly
    case materialBind
    case materialBinding
    case materialBindingCollection
    case materialVariant
    case outputs
    case preview
    case sdrMetadata
    case sourceAsset
    case sourceCode
    case strongerThanDescendants
    case subIdentifier
    case surface
    case universalRenderContext
    case universalSourceType
    case volume
    case weakerThanDescendants
    case connectableAPI
    case coordSysAPI
    case material
    case materialBindingAPI
    case nodeDefAPI
    case nodeGraph
    case shader

    public var token: Tf.Token
    {
      switch self
      {
        case .allPurpose: StaticData.shared.tokens.allPurpose
        case .bindMaterialAs: StaticData.shared.tokens.bindMaterialAs
        case .coordSys: StaticData.shared.tokens.coordSys
        case .displacement: StaticData.shared.tokens.displacement
        case .fallbackStrength: StaticData.shared.tokens.fallbackStrength
        case .full: StaticData.shared.tokens.full
        case .id: StaticData.shared.tokens.id
        case .inputs: StaticData.shared.tokens.inputs
        case .interfaceOnly: StaticData.shared.tokens.interfaceOnly
        case .materialBind: StaticData.shared.tokens.materialBind
        case .materialBinding: StaticData.shared.tokens.materialBinding
        case .materialBindingCollection: StaticData.shared.tokens.materialBindingCollection
        case .materialVariant: StaticData.shared.tokens.materialVariant
        case .outputs: StaticData.shared.tokens.outputs
        case .preview: StaticData.shared.tokens.preview
        case .sdrMetadata: StaticData.shared.tokens.sdrMetadata
        case .sourceAsset: StaticData.shared.tokens.sourceAsset
        case .sourceCode: StaticData.shared.tokens.sourceCode
        case .strongerThanDescendants: StaticData.shared.tokens.strongerThanDescendants
        case .subIdentifier: StaticData.shared.tokens.subIdentifier
        case .surface: StaticData.shared.tokens.surface
        case .universalRenderContext: StaticData.shared.tokens.universalRenderContext
        case .universalSourceType: StaticData.shared.tokens.universalSourceType
        case .volume: StaticData.shared.tokens.volume
        case .weakerThanDescendants: StaticData.shared.tokens.weakerThanDescendants
        case .connectableAPI: StaticData.shared.tokens.ConnectableAPI
        case .coordSysAPI: StaticData.shared.tokens.CoordSysAPI
        case .material: StaticData.shared.tokens.Material
        case .materialBindingAPI: StaticData.shared.tokens.MaterialBindingAPI
        case .nodeDefAPI: StaticData.shared.tokens.NodeDefAPI
        case .nodeGraph: StaticData.shared.tokens.NodeGraph
        case .shader: StaticData.shared.tokens.Shader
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
  nonisolated(unsafe) static let allPurpose = UsdShade.Tokens.allPurpose.token
  nonisolated(unsafe) static let bindMaterialAs = UsdShade.Tokens.bindMaterialAs.token
  nonisolated(unsafe) static let coordSys = UsdShade.Tokens.coordSys.token
  nonisolated(unsafe) static let displacement = UsdShade.Tokens.displacement.token
  nonisolated(unsafe) static let fallbackStrength = UsdShade.Tokens.fallbackStrength.token
  nonisolated(unsafe) static let id = UsdShade.Tokens.id.token
  nonisolated(unsafe) static let inputs = UsdShade.Tokens.inputs.token
  nonisolated(unsafe) static let interfaceOnly = UsdShade.Tokens.interfaceOnly.token
  nonisolated(unsafe) static let materialBind = UsdShade.Tokens.materialBind.token
  nonisolated(unsafe) static let materialBinding = UsdShade.Tokens.materialBinding.token
  nonisolated(unsafe) static let materialBindingCollection = UsdShade.Tokens.materialBindingCollection.token
  nonisolated(unsafe) static let materialVariant = UsdShade.Tokens.materialVariant.token
  nonisolated(unsafe) static let outputs = UsdShade.Tokens.outputs.token
  nonisolated(unsafe) static let preview = UsdShade.Tokens.preview.token
  nonisolated(unsafe) static let sdrMetadata = UsdShade.Tokens.sdrMetadata.token
  nonisolated(unsafe) static let sourceAsset = UsdShade.Tokens.sourceAsset.token
  nonisolated(unsafe) static let sourceCode = UsdShade.Tokens.sourceCode.token
  nonisolated(unsafe) static let strongerThanDescendants = UsdShade.Tokens.strongerThanDescendants.token
  nonisolated(unsafe) static let subIdentifier = UsdShade.Tokens.subIdentifier.token
  nonisolated(unsafe) static let surface = UsdShade.Tokens.surface.token
  nonisolated(unsafe) static let universalRenderContext = UsdShade.Tokens.universalRenderContext.token
  nonisolated(unsafe) static let universalSourceType = UsdShade.Tokens.universalSourceType.token
  nonisolated(unsafe) static let volume = UsdShade.Tokens.volume.token
  nonisolated(unsafe) static let weakerThanDescendants = UsdShade.Tokens.weakerThanDescendants.token
  nonisolated(unsafe) static let connectableAPI = UsdShade.Tokens.connectableAPI.token
  nonisolated(unsafe) static let coordSysAPI = UsdShade.Tokens.coordSysAPI.token
  nonisolated(unsafe) static let material = UsdShade.Tokens.material.token
  nonisolated(unsafe) static let materialBindingAPI = UsdShade.Tokens.materialBindingAPI.token
  nonisolated(unsafe) static let nodeDefAPI = UsdShade.Tokens.nodeDefAPI.token
  nonisolated(unsafe) static let nodeGraph = UsdShade.Tokens.nodeGraph.token
  nonisolated(unsafe) static let shader = UsdShade.Tokens.shader.token
}
