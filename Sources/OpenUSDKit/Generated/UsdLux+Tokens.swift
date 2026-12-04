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

#if canImport(UsdLux)
  import UsdLux
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdLuxTokensType()
}

public extension UsdLux
{
  /// The words the UsdLux library uses, the names of properties are on the schemas, like `UsdLux.ShapingAPI.names.inputs.shaping.cone.angle`.
  enum Tokens: CaseIterable
  {
    case angular
    case automatic
    case consumeAndContinue
    case consumeAndHalt
    case cubeMapVerticalCross
    case filterLink
    case geometry
    case guideRadius
    case ignore
    case independent
    case latlong
    case lightLink
    case lightList
    case materialGlowTintsLight
    case meshLight
    case mirroredBall
    case noMaterialResponse
    case orientToStageUpAxis
    case poleAxis
    case portals
    case scene
    case shadowLink
    case treatAsLine
    case treatAsPoint
    case volumeLight
    case Y
    case Z
    case boundableLightBase
    case cylinderLight
    case diskLight
    case distantLight
    case domeLight
    case domeLight_1
    case geometryLight
    case lightAPI
    case lightFilter
    case lightListAPI
    case listAPI
    case meshLightAPI
    case nonboundableLightBase
    case pluginLight
    case pluginLightFilter
    case portalLight
    case rectLight
    case shadowAPI
    case shapingAPI
    case sphereLight
    case volumeLightAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .angular: StaticData.shared.tokens.angular
        case .automatic: StaticData.shared.tokens.automatic
        case .consumeAndContinue: StaticData.shared.tokens.consumeAndContinue
        case .consumeAndHalt: StaticData.shared.tokens.consumeAndHalt
        case .cubeMapVerticalCross: StaticData.shared.tokens.cubeMapVerticalCross
        case .filterLink: StaticData.shared.tokens.filterLink
        case .geometry: StaticData.shared.tokens.geometry
        case .guideRadius: StaticData.shared.tokens.guideRadius
        case .ignore: StaticData.shared.tokens.ignore
        case .independent: StaticData.shared.tokens.independent
        case .latlong: StaticData.shared.tokens.latlong
        case .lightLink: StaticData.shared.tokens.lightLink
        case .lightList: StaticData.shared.tokens.lightList
        case .materialGlowTintsLight: StaticData.shared.tokens.materialGlowTintsLight
        case .meshLight: StaticData.shared.tokens.MeshLight
        case .mirroredBall: StaticData.shared.tokens.mirroredBall
        case .noMaterialResponse: StaticData.shared.tokens.noMaterialResponse
        case .orientToStageUpAxis: StaticData.shared.tokens.orientToStageUpAxis
        case .poleAxis: StaticData.shared.tokens.poleAxis
        case .portals: StaticData.shared.tokens.portals
        case .scene: StaticData.shared.tokens.scene
        case .shadowLink: StaticData.shared.tokens.shadowLink
        case .treatAsLine: StaticData.shared.tokens.treatAsLine
        case .treatAsPoint: StaticData.shared.tokens.treatAsPoint
        case .volumeLight: StaticData.shared.tokens.VolumeLight
        case .Y: StaticData.shared.tokens.Y
        case .Z: StaticData.shared.tokens.Z
        case .boundableLightBase: StaticData.shared.tokens.BoundableLightBase
        case .cylinderLight: StaticData.shared.tokens.CylinderLight
        case .diskLight: StaticData.shared.tokens.DiskLight
        case .distantLight: StaticData.shared.tokens.DistantLight
        case .domeLight: StaticData.shared.tokens.DomeLight
        case .domeLight_1: StaticData.shared.tokens.DomeLight_1
        case .geometryLight: StaticData.shared.tokens.GeometryLight
        case .lightAPI: StaticData.shared.tokens.LightAPI
        case .lightFilter: StaticData.shared.tokens.LightFilter
        case .lightListAPI: StaticData.shared.tokens.LightListAPI
        case .listAPI: StaticData.shared.tokens.ListAPI
        case .meshLightAPI: StaticData.shared.tokens.MeshLightAPI
        case .nonboundableLightBase: StaticData.shared.tokens.NonboundableLightBase
        case .pluginLight: StaticData.shared.tokens.PluginLight
        case .pluginLightFilter: StaticData.shared.tokens.PluginLightFilter
        case .portalLight: StaticData.shared.tokens.PortalLight
        case .rectLight: StaticData.shared.tokens.RectLight
        case .shadowAPI: StaticData.shared.tokens.ShadowAPI
        case .shapingAPI: StaticData.shared.tokens.ShapingAPI
        case .sphereLight: StaticData.shared.tokens.SphereLight
        case .volumeLightAPI: StaticData.shared.tokens.VolumeLightAPI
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
  nonisolated(unsafe) static let angular = UsdLux.Tokens.angular.token
  nonisolated(unsafe) static let automatic = UsdLux.Tokens.automatic.token
  nonisolated(unsafe) static let consumeAndContinue = UsdLux.Tokens.consumeAndContinue.token
  nonisolated(unsafe) static let consumeAndHalt = UsdLux.Tokens.consumeAndHalt.token
  nonisolated(unsafe) static let cubeMapVerticalCross = UsdLux.Tokens.cubeMapVerticalCross.token
  nonisolated(unsafe) static let filterLink = UsdLux.Tokens.filterLink.token
  nonisolated(unsafe) static let geometry = UsdLux.Tokens.geometry.token
  nonisolated(unsafe) static let guideRadius = UsdLux.Tokens.guideRadius.token
  nonisolated(unsafe) static let ignore = UsdLux.Tokens.ignore.token
  nonisolated(unsafe) static let independent = UsdLux.Tokens.independent.token
  nonisolated(unsafe) static let latlong = UsdLux.Tokens.latlong.token
  nonisolated(unsafe) static let lightLink = UsdLux.Tokens.lightLink.token
  nonisolated(unsafe) static let lightList = UsdLux.Tokens.lightList.token
  nonisolated(unsafe) static let materialGlowTintsLight = UsdLux.Tokens.materialGlowTintsLight.token
  nonisolated(unsafe) static let meshLight = UsdLux.Tokens.meshLight.token
  nonisolated(unsafe) static let mirroredBall = UsdLux.Tokens.mirroredBall.token
  nonisolated(unsafe) static let noMaterialResponse = UsdLux.Tokens.noMaterialResponse.token
  nonisolated(unsafe) static let orientToStageUpAxis = UsdLux.Tokens.orientToStageUpAxis.token
  nonisolated(unsafe) static let poleAxis = UsdLux.Tokens.poleAxis.token
  nonisolated(unsafe) static let portals = UsdLux.Tokens.portals.token
  nonisolated(unsafe) static let scene = UsdLux.Tokens.scene.token
  nonisolated(unsafe) static let shadowLink = UsdLux.Tokens.shadowLink.token
  nonisolated(unsafe) static let treatAsLine = UsdLux.Tokens.treatAsLine.token
  nonisolated(unsafe) static let treatAsPoint = UsdLux.Tokens.treatAsPoint.token
  nonisolated(unsafe) static let volumeLight = UsdLux.Tokens.volumeLight.token
  nonisolated(unsafe) static let Y = UsdLux.Tokens.Y.token
  nonisolated(unsafe) static let Z = UsdLux.Tokens.Z.token
  nonisolated(unsafe) static let boundableLightBase = UsdLux.Tokens.boundableLightBase.token
  nonisolated(unsafe) static let cylinderLight = UsdLux.Tokens.cylinderLight.token
  nonisolated(unsafe) static let diskLight = UsdLux.Tokens.diskLight.token
  nonisolated(unsafe) static let distantLight = UsdLux.Tokens.distantLight.token
  nonisolated(unsafe) static let domeLight = UsdLux.Tokens.domeLight.token
  nonisolated(unsafe) static let domeLight_1 = UsdLux.Tokens.domeLight_1.token
  nonisolated(unsafe) static let geometryLight = UsdLux.Tokens.geometryLight.token
  nonisolated(unsafe) static let lightAPI = UsdLux.Tokens.lightAPI.token
  nonisolated(unsafe) static let lightFilter = UsdLux.Tokens.lightFilter.token
  nonisolated(unsafe) static let lightListAPI = UsdLux.Tokens.lightListAPI.token
  nonisolated(unsafe) static let listAPI = UsdLux.Tokens.listAPI.token
  nonisolated(unsafe) static let meshLightAPI = UsdLux.Tokens.meshLightAPI.token
  nonisolated(unsafe) static let nonboundableLightBase = UsdLux.Tokens.nonboundableLightBase.token
  nonisolated(unsafe) static let pluginLight = UsdLux.Tokens.pluginLight.token
  nonisolated(unsafe) static let pluginLightFilter = UsdLux.Tokens.pluginLightFilter.token
  nonisolated(unsafe) static let portalLight = UsdLux.Tokens.portalLight.token
  nonisolated(unsafe) static let rectLight = UsdLux.Tokens.rectLight.token
  nonisolated(unsafe) static let shadowAPI = UsdLux.Tokens.shadowAPI.token
  nonisolated(unsafe) static let shapingAPI = UsdLux.Tokens.shapingAPI.token
  nonisolated(unsafe) static let sphereLight = UsdLux.Tokens.sphereLight.token
  nonisolated(unsafe) static let volumeLightAPI = UsdLux.Tokens.volumeLightAPI.token
}
