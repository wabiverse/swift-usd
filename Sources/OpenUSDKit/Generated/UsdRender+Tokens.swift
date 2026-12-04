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

#if canImport(UsdRender)
  import UsdRender
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdRenderTokensType()
}

public extension UsdRender
{
  /// The words the UsdRender library uses, the names of properties are on the schemas, like `UsdRender.SettingsBase.names.camera`.
  enum Tokens: CaseIterable
  {
    case adjustApertureHeight
    case adjustApertureWidth
    case adjustPixelAspectRatio
    case aspectRatioConformPolicy
    case camera
    case color3f
    case command
    case cropAperture
    case dataType
    case dataWindowNDC
    case deepRaster
    case disableDepthOfField
    case disableMotionBlur
    case expandAperture
    case fileName
    case full
    case includedPurposes
    case inputPasses
    case instantaneousShutter
    case intrinsic
    case lpe
    case materialBindingPurposes
    case orderedVars
    case passType
    case pixelAspectRatio
    case preview
    case primvar
    case productName
    case products
    case productType
    case raster
    case raw
    case renderingColorSpace
    case renderSettingsPrimPath
    case renderSource
    case renderVisibility
    case resolution
    case sourceName
    case sourceType
    case renderPass
    case renderProduct
    case renderSettings
    case renderSettingsBase
    case renderVar

    public var token: Tf.Token
    {
      switch self
      {
        case .adjustApertureHeight: StaticData.shared.tokens.adjustApertureHeight
        case .adjustApertureWidth: StaticData.shared.tokens.adjustApertureWidth
        case .adjustPixelAspectRatio: StaticData.shared.tokens.adjustPixelAspectRatio
        case .aspectRatioConformPolicy: StaticData.shared.tokens.aspectRatioConformPolicy
        case .camera: StaticData.shared.tokens.camera
        case .color3f: StaticData.shared.tokens.color3f
        case .command: StaticData.shared.tokens.command
        case .cropAperture: StaticData.shared.tokens.cropAperture
        case .dataType: StaticData.shared.tokens.dataType
        case .dataWindowNDC: StaticData.shared.tokens.dataWindowNDC
        case .deepRaster: StaticData.shared.tokens.deepRaster
        case .disableDepthOfField: StaticData.shared.tokens.disableDepthOfField
        case .disableMotionBlur: StaticData.shared.tokens.disableMotionBlur
        case .expandAperture: StaticData.shared.tokens.expandAperture
        case .fileName: StaticData.shared.tokens.fileName
        case .full: StaticData.shared.tokens.full
        case .includedPurposes: StaticData.shared.tokens.includedPurposes
        case .inputPasses: StaticData.shared.tokens.inputPasses
        case .instantaneousShutter: StaticData.shared.tokens.instantaneousShutter
        case .intrinsic: StaticData.shared.tokens.intrinsic
        case .lpe: StaticData.shared.tokens.lpe
        case .materialBindingPurposes: StaticData.shared.tokens.materialBindingPurposes
        case .orderedVars: StaticData.shared.tokens.orderedVars
        case .passType: StaticData.shared.tokens.passType
        case .pixelAspectRatio: StaticData.shared.tokens.pixelAspectRatio
        case .preview: StaticData.shared.tokens.preview
        case .primvar: StaticData.shared.tokens.primvar
        case .productName: StaticData.shared.tokens.productName
        case .products: StaticData.shared.tokens.products
        case .productType: StaticData.shared.tokens.productType
        case .raster: StaticData.shared.tokens.raster
        case .raw: StaticData.shared.tokens.raw
        case .renderingColorSpace: StaticData.shared.tokens.renderingColorSpace
        case .renderSettingsPrimPath: StaticData.shared.tokens.renderSettingsPrimPath
        case .renderSource: StaticData.shared.tokens.renderSource
        case .renderVisibility: StaticData.shared.tokens.renderVisibility
        case .resolution: StaticData.shared.tokens.resolution
        case .sourceName: StaticData.shared.tokens.sourceName
        case .sourceType: StaticData.shared.tokens.sourceType
        case .renderPass: StaticData.shared.tokens.RenderPass
        case .renderProduct: StaticData.shared.tokens.RenderProduct
        case .renderSettings: StaticData.shared.tokens.RenderSettings
        case .renderSettingsBase: StaticData.shared.tokens.RenderSettingsBase
        case .renderVar: StaticData.shared.tokens.RenderVar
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
  nonisolated(unsafe) static let adjustApertureHeight = UsdRender.Tokens.adjustApertureHeight.token
  nonisolated(unsafe) static let adjustApertureWidth = UsdRender.Tokens.adjustApertureWidth.token
  nonisolated(unsafe) static let adjustPixelAspectRatio = UsdRender.Tokens.adjustPixelAspectRatio.token
  nonisolated(unsafe) static let aspectRatioConformPolicy = UsdRender.Tokens.aspectRatioConformPolicy.token
  nonisolated(unsafe) static let color3f = UsdRender.Tokens.color3f.token
  nonisolated(unsafe) static let command = UsdRender.Tokens.command.token
  nonisolated(unsafe) static let cropAperture = UsdRender.Tokens.cropAperture.token
  nonisolated(unsafe) static let dataType = UsdRender.Tokens.dataType.token
  nonisolated(unsafe) static let dataWindowNDC = UsdRender.Tokens.dataWindowNDC.token
  nonisolated(unsafe) static let deepRaster = UsdRender.Tokens.deepRaster.token
  nonisolated(unsafe) static let disableDepthOfField = UsdRender.Tokens.disableDepthOfField.token
  nonisolated(unsafe) static let disableMotionBlur = UsdRender.Tokens.disableMotionBlur.token
  nonisolated(unsafe) static let expandAperture = UsdRender.Tokens.expandAperture.token
  nonisolated(unsafe) static let fileName = UsdRender.Tokens.fileName.token
  nonisolated(unsafe) static let includedPurposes = UsdRender.Tokens.includedPurposes.token
  nonisolated(unsafe) static let inputPasses = UsdRender.Tokens.inputPasses.token
  nonisolated(unsafe) static let instantaneousShutter = UsdRender.Tokens.instantaneousShutter.token
  nonisolated(unsafe) static let intrinsic = UsdRender.Tokens.intrinsic.token
  nonisolated(unsafe) static let lpe = UsdRender.Tokens.lpe.token
  nonisolated(unsafe) static let materialBindingPurposes = UsdRender.Tokens.materialBindingPurposes.token
  nonisolated(unsafe) static let orderedVars = UsdRender.Tokens.orderedVars.token
  nonisolated(unsafe) static let passType = UsdRender.Tokens.passType.token
  nonisolated(unsafe) static let pixelAspectRatio = UsdRender.Tokens.pixelAspectRatio.token
  nonisolated(unsafe) static let primvar = UsdRender.Tokens.primvar.token
  nonisolated(unsafe) static let productName = UsdRender.Tokens.productName.token
  nonisolated(unsafe) static let products = UsdRender.Tokens.products.token
  nonisolated(unsafe) static let productType = UsdRender.Tokens.productType.token
  nonisolated(unsafe) static let raster = UsdRender.Tokens.raster.token
  nonisolated(unsafe) static let raw = UsdRender.Tokens.raw.token
  nonisolated(unsafe) static let renderingColorSpace = UsdRender.Tokens.renderingColorSpace.token
  nonisolated(unsafe) static let renderSettingsPrimPath = UsdRender.Tokens.renderSettingsPrimPath.token
  nonisolated(unsafe) static let renderSource = UsdRender.Tokens.renderSource.token
  nonisolated(unsafe) static let resolution = UsdRender.Tokens.resolution.token
  nonisolated(unsafe) static let sourceName = UsdRender.Tokens.sourceName.token
  nonisolated(unsafe) static let sourceType = UsdRender.Tokens.sourceType.token
  nonisolated(unsafe) static let renderPass = UsdRender.Tokens.renderPass.token
  nonisolated(unsafe) static let renderProduct = UsdRender.Tokens.renderProduct.token
  nonisolated(unsafe) static let renderSettings = UsdRender.Tokens.renderSettings.token
  nonisolated(unsafe) static let renderSettingsBase = UsdRender.Tokens.renderSettingsBase.token
  nonisolated(unsafe) static let renderVar = UsdRender.Tokens.renderVar.token
}
