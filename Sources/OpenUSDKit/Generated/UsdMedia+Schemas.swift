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
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdMedia
  import Vt
#else
  import OpenUSD
#endif

/* ----- SpatialAudio. ----- */

public typealias UsdMediaSpatialAudio = Pixar.UsdMediaSpatialAudio

public extension UsdMedia
{
  /// The SpatialAudio primitive defines basic properties for encoding playback of an audio file or
  /// stream within a USD Stage. The SpatialAudio schema derives from UsdGeomXformable since it can
  /// support full spatial audio while also supporting non-spatial mono and stereo sounds. One or more
  /// SpatialAudio prims can be placed anywhere in the namespace, though it is advantageous to place
  /// truly spatial audio prims under/inside the models from which the sound emanates, so that the
  /// audio prim need only be transformed relative to the model, rather than copying its animation.
  typealias SpatialAudio = UsdMediaSpatialAudio
}

public extension UsdMedia.SpatialAudio
{
  /// The values the schema allows for `auralMode`.
  struct AuralMode: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let spatial = Self("spatial")
    public static let nonSpatial = Self("nonSpatial")

    public static let allCases: [Self] = [.spatial, .nonSpatial]
  }

  /// The values the schema allows for `playbackMode`.
  struct PlaybackMode: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let onceFromStart = Self("onceFromStart")
    public static let onceFromStartToEnd = Self("onceFromStartToEnd")
    public static let loopFromStart = Self("loopFromStart")
    public static let loopFromStartToEnd = Self("loopFromStartToEnd")
    public static let loopFromStage = Self("loopFromStage")

    public static let allCases: [Self] = [.onceFromStart, .onceFromStartToEnd, .loopFromStart, .loopFromStartToEnd, .loopFromStage]
  }
}

private enum UsdMediaSpatialAudioKeys
{
  static let filePath = Usd.UniformProperty<Sdf.AssetPath>("filePath", .asset, Sdf.AssetPath(""))
  static let auralMode = Usd.UniformProperty<UsdMedia.SpatialAudio.AuralMode>("auralMode", .token, .spatial)
  static let playbackMode = Usd.UniformProperty<UsdMedia.SpatialAudio.PlaybackMode>("playbackMode", .token, .onceFromStart)
  static let startTime = Usd.UniformProperty<Gf.TimeCode>("startTime", .timeCode, Gf.TimeCode(0))
  static let endTime = Usd.UniformProperty<Gf.TimeCode>("endTime", .timeCode, Gf.TimeCode(0))
  static let mediaOffset = Usd.UniformProperty<Double>("mediaOffset", .double, 0)
  static let gain = Usd.Property<Double>("gain", .double, 1.0)
}

extension UsdMedia.SpatialAudio: UsdGeom.XformableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("SpatialAudio")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdMedia.SpatialAudio
{
  /// Path to the audio file. In general, the formats allowed for audio files is no more constrained
  /// by USD than is image-type. As with images, however, usdz has stricter requirements based on DMA
  /// and format support in browsers and consumer devices. The allowed audio filetypes for usdz are
  /// M4A, MP3, WAV (in order of preference). Usdz Specification
  var filePath: Usd.UniformProperty<Sdf.AssetPath>
  {
    UsdMediaSpatialAudioKeys.filePath
  }

  /// Determines how audio should be played. Valid values are: - spatial: Play the audio in 3D space
  /// if the device can support spatial audio. if not, fall back to mono. - nonSpatial: Play the audio
  /// without regard to the SpatialAudio prim's position. If the audio media contains any form of
  /// stereo or other multi-channel sound, it is left to the application to determine whether the
  /// listener's position should be taken into account. We expect nonSpatial to be the choice for
  /// ambient sounds and music sound-tracks.
  var auralMode: Usd.UniformProperty<UsdMedia.SpatialAudio.AuralMode>
  {
    UsdMediaSpatialAudioKeys.auralMode
  }

  /// Along with startTime and endTime, determines when the audio playback should start and stop
  /// during the stage's animation playback and whether the audio should loop during its duration.
  /// Valid values are: - onceFromStart: Play the audio once, starting at startTime, continuing until
  /// the audio completes. - onceFromStartToEnd: Play the audio once beginning at startTime,
  /// continuing until endTime or until the audio completes, whichever comes first. - loopFromStart:
  /// Start playing the audio at startTime and continue looping through to the stage's authored
  /// endTimeCode. - loopFromStartToEnd: Start playing the audio at startTime and continue looping
  /// through, stopping the audio at endTime. - loopFromStage: Start playing the audio at the stage's
  /// authored startTimeCode and continue looping through to the stage's authored endTimeCode. This
  /// can be useful for ambient sounds that should always be active.
  var playbackMode: Usd.UniformProperty<UsdMedia.SpatialAudio.PlaybackMode>
  {
    UsdMediaSpatialAudioKeys.playbackMode
  }

  /// Expressed in the timeCodesPerSecond of the containing stage, startTime specifies when the audio
  /// stream will start playing during animation playback. This value is ignored when playbackMode is
  /// set to loopFromStage as, in this mode, the audio will always start at the stage's authored
  /// startTimeCode. Note that startTime is expressed as a timecode so that the stage can properly
  /// apply layer offsets when resolving its value. See Usd_SpatialAudio_TimeScaling for more details
  /// and caveats.
  var startTime: Usd.UniformProperty<Gf.TimeCode>
  {
    UsdMediaSpatialAudioKeys.startTime
  }

  /// Expressed in the timeCodesPerSecond of the containing stage, endTime specifies when the audio
  /// stream will cease playing during animation playback if the length of the referenced audio clip
  /// is longer than desired. This only applies if playbackMode is set to onceFromStartToEnd or
  /// loopFromStartToEnd, otherwise the endTimeCode of the stage is used instead of endTime. If
  /// endTime is less than startTime, it is expected that the audio will instead be played from
  /// endTime to startTime. Note that endTime is expressed as a timecode so that the stage can
  /// properly apply layer offsets when resolving its value. See Usd_SpatialAudio_TimeScaling for more
  /// details and caveats.
  var endTime: Usd.UniformProperty<Gf.TimeCode>
  {
    UsdMediaSpatialAudioKeys.endTime
  }

  /// Expressed in seconds, mediaOffset specifies the offset from the referenced audio file's
  /// beginning at which we should begin playback when stage playback reaches the time that prim's
  /// audio should start. If the prim's playbackMode is a looping mode, mediaOffset is applied only to
  /// the first run-through of the audio clip; the second and all other loops begin from the start of
  /// the audio clip.
  var mediaOffset: Usd.UniformProperty<Double>
  {
    UsdMediaSpatialAudioKeys.mediaOffset
  }

  /// Multiplier on the incoming audio signal. A value of 0 "mutes" the signal. Negative values will
  /// be clamped to 0.
  var gain: Usd.Property<Double>
  {
    UsdMediaSpatialAudioKeys.gain
  }
}

/* ----- AssetPreviewsAPI. ----- */

public typealias UsdMediaAssetPreviewsAPI = Pixar.UsdMediaAssetPreviewsAPI

public extension UsdMedia
{
  /// AssetPreviewsAPI is the interface for authoring and accessing precomputed, lightweight previews
  /// of assets. It is an applied schema, which means that an arbitrary number of prims on a stage can
  /// have the schema applied and therefore can contain previews; however, to access a stage's
  /// "default" previews, one consults the stage's `defaultPrim`.
  typealias AssetPreviewsAPI = UsdMediaAssetPreviewsAPI
}

extension UsdMedia.AssetPreviewsAPI: Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("AssetPreviewsAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdMedia.AssetPreviewsAPI
  {
    Apply(prim)
  }
}

/* ----- AuthorshipAPI. ----- */

public typealias UsdMediaAuthorshipAPI = Pixar.UsdMediaAuthorshipAPI

public extension UsdMedia
{
  /// Records who or what authored a prim.
  typealias AuthorshipAPI = UsdMediaAuthorshipAPI
}

private enum UsdMediaAuthorshipAPIKeys
{
  static let softwarePackage = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:softwarePackage", .string, nil)
  static let softwareVersion = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:softwareVersion", .string, nil)
  static let digitalSourceType = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:digitalSourceType", .string, nil)
  static let creator = Usd.UniformProperty<[String]?>("authorship:__INSTANCE_NAME__:creator", .stringArray, nil)
  static let description = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:description", .string, nil)
  static let inputs = Usd.UniformProperty<[String]?>("authorship:__INSTANCE_NAME__:inputs", .stringArray, nil)
  static let created = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:created", .string, nil)
  static let instanceID = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:instanceID", .string, nil)
  static let usageTerms = Usd.UniformProperty<String?>("authorship:__INSTANCE_NAME__:usageTerms", .string, nil)
  static let copyrightOwner = Usd.UniformProperty<[String]?>("authorship:__INSTANCE_NAME__:copyrightOwner", .stringArray, nil)
  static let contact = Usd.UniformProperty<[String]?>("authorship:__INSTANCE_NAME__:contact", .stringArray, nil)
}

extension UsdMedia.AuthorshipAPI: Usd.MultipleApplySchema
{
  public static let schemaType = Tf.Token("AuthorshipAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdMedia.AuthorshipAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Keys where Holder == UsdMedia.AuthorshipAPI
{
  /// The tool or system that most directly wrote the USD data for this prim. Must be a tool (e.g.,
  /// `org.blender`), not a person; human contributors belong in `creator`. If an AI model runs inside
  /// a host application, name the model itself. If someone authored the data directly with the
  /// OpenUSD API in an unnamed script, the softwarePackage would be `OpenUSD`.
  var softwarePackage: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.softwarePackage
  }

  /// The version of the softwarePackage that created this record, not of the asset. If a hosted
  /// service provides no stable version, use the provided build label or hash, and rely on `created`
  /// to pin down the iteration's ordering.
  var softwareVersion: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.softwareVersion
  }

  /// A URI describing the nature of the creative process, such as whether the content is human-made
  /// or AI-generated.
  var digitalSourceType: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.digitalSourceType
  }

  /// Human-readable names of the artists, studios, or services that contributed to this authoring
  /// step. Intended for display. Corresponds to `dc:creator`.
  var creator: Usd.UniformProperty<[String]?>
  {
    UsdMediaAuthorshipAPIKeys.creator
  }

  /// Free-form description of how the prim was created. Better suited to technique notes, reference
  /// material, or history. For specific, itemized inputs, prefer `inputs` instead.
  var description: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.description
  }

  /// The inputs that shaped this authoring step, as flattened (name, value) pairs. For example,
  /// `["prompt", "A fluffy bunny", "seed", "1234567"]`. Not specific to generative AI; a human
  /// authoring step can record its reference art, schematics, or design specs the same way.
  var inputs: Usd.UniformProperty<[String]?>
  {
    UsdMediaAuthorshipAPIKeys.inputs
  }

  /// An ISO 8601 timestamp indicating when this authoring step occurred (e.g.,
  /// `2025-02-16T12:03:17+01:00`), which may differ from the original creation time of the asset.
  var created: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.created
  }

  /// A unique identifier for this run's output, such as a single generative AI result. A UUID4 is
  /// recommended. Do not encode personal author information.
  var instanceID: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.instanceID
  }

  /// The license or usage terms for this asset.
  var usageTerms: Usd.UniformProperty<String?>
  {
    UsdMediaAuthorshipAPIKeys.usageTerms
  }

  /// Entities holding copyright in this content, which may differ from `creator` (e.g., a studio
  /// owning an artist's work). Corresponds to `xmpRights:Owner`.
  var copyrightOwner: Usd.UniformProperty<[String]?>
  {
    UsdMediaAuthorshipAPIKeys.copyrightOwner
  }

  /// Contact information for inquiries about this asset, such as an email address, support URL, or
  /// licensing page.
  var contact: Usd.UniformProperty<[String]?>
  {
    UsdMediaAuthorshipAPIKeys.contact
  }
}
