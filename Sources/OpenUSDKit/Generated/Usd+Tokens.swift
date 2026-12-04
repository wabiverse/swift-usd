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

#if canImport(Usd)
  import Usd
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdTokensType()
}

public extension Usd
{
  /// The words the Usd library uses, the names of properties are on the schemas, like `Usd.ColorSpaceAPI.names.colorSpace.name`.
  enum Tokens: CaseIterable
  {
    case apiSchemas
    case automatic
    case clips
    case clipSets
    case collection
    case colorSpaceDefinition
    case custom
    case exclude
    case expandPrims
    case expandPrimsAndProperties
    case explicitOnly
    case expression
    case fallbackPrimTypes
    case relationship
    case apiSchemaBase
    case clipsAPI
    case collectionAPI
    case colorSpaceAPI
    case colorSpaceDefinitionAPI
    case modelAPI
    case typed

    public var token: Tf.Token
    {
      switch self
      {
        case .apiSchemas: StaticData.shared.tokens.apiSchemas
        case .automatic: StaticData.shared.tokens.automatic
        case .clips: StaticData.shared.tokens.clips
        case .clipSets: StaticData.shared.tokens.clipSets
        case .collection: StaticData.shared.tokens.collection
        case .colorSpaceDefinition: StaticData.shared.tokens.colorSpaceDefinition
        case .custom: StaticData.shared.tokens.custom
        case .exclude: StaticData.shared.tokens.exclude
        case .expandPrims: StaticData.shared.tokens.expandPrims
        case .expandPrimsAndProperties: StaticData.shared.tokens.expandPrimsAndProperties
        case .explicitOnly: StaticData.shared.tokens.explicitOnly
        case .expression: StaticData.shared.tokens.expression
        case .fallbackPrimTypes: StaticData.shared.tokens.fallbackPrimTypes
        case .relationship: StaticData.shared.tokens.relationship
        case .apiSchemaBase: StaticData.shared.tokens.APISchemaBase
        case .clipsAPI: StaticData.shared.tokens.ClipsAPI
        case .collectionAPI: StaticData.shared.tokens.CollectionAPI
        case .colorSpaceAPI: StaticData.shared.tokens.ColorSpaceAPI
        case .colorSpaceDefinitionAPI: StaticData.shared.tokens.ColorSpaceDefinitionAPI
        case .modelAPI: StaticData.shared.tokens.ModelAPI
        case .typed: StaticData.shared.tokens.Typed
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
  nonisolated(unsafe) static let apiSchemas = Usd.Tokens.apiSchemas.token
  nonisolated(unsafe) static let clips = Usd.Tokens.clips.token
  nonisolated(unsafe) static let clipSets = Usd.Tokens.clipSets.token
  nonisolated(unsafe) static let collection = Usd.Tokens.collection.token
  nonisolated(unsafe) static let colorSpaceDefinition = Usd.Tokens.colorSpaceDefinition.token
  nonisolated(unsafe) static let custom = Usd.Tokens.custom.token
  nonisolated(unsafe) static let exclude = Usd.Tokens.exclude.token
  nonisolated(unsafe) static let expandPrims = Usd.Tokens.expandPrims.token
  nonisolated(unsafe) static let expandPrimsAndProperties = Usd.Tokens.expandPrimsAndProperties.token
  nonisolated(unsafe) static let explicitOnly = Usd.Tokens.explicitOnly.token
  nonisolated(unsafe) static let expression = Usd.Tokens.expression.token
  nonisolated(unsafe) static let fallbackPrimTypes = Usd.Tokens.fallbackPrimTypes.token
  nonisolated(unsafe) static let relationship = Usd.Tokens.relationship.token
  nonisolated(unsafe) static let apiSchemaBase = Usd.Tokens.apiSchemaBase.token
  nonisolated(unsafe) static let clipsAPI = Usd.Tokens.clipsAPI.token
  nonisolated(unsafe) static let collectionAPI = Usd.Tokens.collectionAPI.token
  nonisolated(unsafe) static let colorSpaceAPI = Usd.Tokens.colorSpaceAPI.token
  nonisolated(unsafe) static let colorSpaceDefinitionAPI = Usd.Tokens.colorSpaceDefinitionAPI.token
  nonisolated(unsafe) static let modelAPI = Usd.Tokens.modelAPI.token
  nonisolated(unsafe) static let typed = Usd.Tokens.typed.token
}
