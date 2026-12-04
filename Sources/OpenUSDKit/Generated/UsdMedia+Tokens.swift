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

#if canImport(UsdMedia)
  import UsdMedia
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdMediaTokensType()
}

public extension UsdMedia
{
  /// The words the UsdMedia library uses, the names of properties are on the schemas, like `UsdMedia.SpatialAudio.names.filePath`.
  enum Tokens: CaseIterable
  {
    case auralMode
    case authorship
    case defaultImage
    case endTime
    case filePath
    case gain
    case loopFromStage
    case loopFromStart
    case loopFromStartToEnd
    case mediaOffset
    case nonSpatial
    case onceFromStart
    case onceFromStartToEnd
    case playbackMode
    case previews
    case previewThumbnails
    case previewThumbnailsDefault
    case spatial
    case startTime
    case thumbnails
    case assetPreviewsAPI
    case authorshipAPI
    case spatialAudio

    public var token: Tf.Token
    {
      switch self
      {
        case .auralMode: StaticData.shared.tokens.auralMode
        case .authorship: StaticData.shared.tokens.authorship
        case .defaultImage: StaticData.shared.tokens.defaultImage
        case .endTime: StaticData.shared.tokens.endTime
        case .filePath: StaticData.shared.tokens.filePath
        case .gain: StaticData.shared.tokens.gain
        case .loopFromStage: StaticData.shared.tokens.loopFromStage
        case .loopFromStart: StaticData.shared.tokens.loopFromStart
        case .loopFromStartToEnd: StaticData.shared.tokens.loopFromStartToEnd
        case .mediaOffset: StaticData.shared.tokens.mediaOffset
        case .nonSpatial: StaticData.shared.tokens.nonSpatial
        case .onceFromStart: StaticData.shared.tokens.onceFromStart
        case .onceFromStartToEnd: StaticData.shared.tokens.onceFromStartToEnd
        case .playbackMode: StaticData.shared.tokens.playbackMode
        case .previews: StaticData.shared.tokens.previews
        case .previewThumbnails: StaticData.shared.tokens.previewThumbnails
        case .previewThumbnailsDefault: StaticData.shared.tokens.previewThumbnailsDefault
        case .spatial: StaticData.shared.tokens.spatial
        case .startTime: StaticData.shared.tokens.startTime
        case .thumbnails: StaticData.shared.tokens.thumbnails
        case .assetPreviewsAPI: StaticData.shared.tokens.AssetPreviewsAPI
        case .authorshipAPI: StaticData.shared.tokens.AuthorshipAPI
        case .spatialAudio: StaticData.shared.tokens.SpatialAudio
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
  nonisolated(unsafe) static let auralMode = UsdMedia.Tokens.auralMode.token
  nonisolated(unsafe) static let authorship = UsdMedia.Tokens.authorship.token
  nonisolated(unsafe) static let defaultImage = UsdMedia.Tokens.defaultImage.token
  nonisolated(unsafe) static let endTime = UsdMedia.Tokens.endTime.token
  nonisolated(unsafe) static let filePath = UsdMedia.Tokens.filePath.token
  nonisolated(unsafe) static let gain = UsdMedia.Tokens.gain.token
  nonisolated(unsafe) static let loopFromStage = UsdMedia.Tokens.loopFromStage.token
  nonisolated(unsafe) static let loopFromStart = UsdMedia.Tokens.loopFromStart.token
  nonisolated(unsafe) static let loopFromStartToEnd = UsdMedia.Tokens.loopFromStartToEnd.token
  nonisolated(unsafe) static let mediaOffset = UsdMedia.Tokens.mediaOffset.token
  nonisolated(unsafe) static let nonSpatial = UsdMedia.Tokens.nonSpatial.token
  nonisolated(unsafe) static let onceFromStart = UsdMedia.Tokens.onceFromStart.token
  nonisolated(unsafe) static let onceFromStartToEnd = UsdMedia.Tokens.onceFromStartToEnd.token
  nonisolated(unsafe) static let playbackMode = UsdMedia.Tokens.playbackMode.token
  nonisolated(unsafe) static let previews = UsdMedia.Tokens.previews.token
  nonisolated(unsafe) static let spatial = UsdMedia.Tokens.spatial.token
  nonisolated(unsafe) static let startTime = UsdMedia.Tokens.startTime.token
  nonisolated(unsafe) static let thumbnails = UsdMedia.Tokens.thumbnails.token
  nonisolated(unsafe) static let assetPreviewsAPI = UsdMedia.Tokens.assetPreviewsAPI.token
  nonisolated(unsafe) static let authorshipAPI = UsdMedia.Tokens.authorshipAPI.token
  nonisolated(unsafe) static let spatialAudio = UsdMedia.Tokens.spatialAudio.token
}
