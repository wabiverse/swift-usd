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

#if canImport(Tf)
  import Tf
#else
  import OpenUSD
#endif

/// names with colons, from before the schemas spelled them with dots.
public extension Tf.Token
{
  @available(*, deprecated, message: "use UsdLux.DistantLight.names.inputs.angle")
  static var inputsAngle: Tf.Token
  {
    UsdLux.DistantLight.names.inputs.angle
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.color")
  static var inputsColor: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.color
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.colorTemperature")
  static var inputsColorTemperature: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.colorTemperature
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.diffuse")
  static var inputsDiffuse: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.diffuse
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.enableColorTemperature")
  static var inputsEnableColorTemperature: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.enableColorTemperature
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.exposure")
  static var inputsExposure: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.exposure
  }

  @available(*, deprecated, message: "use UsdLux.RectLight.names.inputs.height")
  static var inputsHeight: Tf.Token
  {
    UsdLux.RectLight.names.inputs.height
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.intensity")
  static var inputsIntensity: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.intensity
  }

  @available(*, deprecated, message: "use UsdLux.CylinderLight.names.inputs.length")
  static var inputsLength: Tf.Token
  {
    UsdLux.CylinderLight.names.inputs.length
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.normalize")
  static var inputsNormalize: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.normalize
  }

  @available(*, deprecated, message: "use UsdLux.SphereLight.names.inputs.radius")
  static var inputsRadius: Tf.Token
  {
    UsdLux.SphereLight.names.inputs.radius
  }

  @available(*, deprecated, message: "use UsdLux.ShadowAPI.names.inputs.shadow.color")
  static var inputsShadowColor: Tf.Token
  {
    UsdLux.ShadowAPI.names.inputs.shadow.color
  }

  @available(*, deprecated, message: "use UsdLux.ShadowAPI.names.inputs.shadow.distance")
  static var inputsShadowDistance: Tf.Token
  {
    UsdLux.ShadowAPI.names.inputs.shadow.distance
  }

  @available(*, deprecated, message: "use UsdLux.ShadowAPI.names.inputs.shadow.enable")
  static var inputsShadowEnable: Tf.Token
  {
    UsdLux.ShadowAPI.names.inputs.shadow.enable
  }

  @available(*, deprecated, message: "use UsdLux.ShadowAPI.names.inputs.shadow.falloff")
  static var inputsShadowFalloff: Tf.Token
  {
    UsdLux.ShadowAPI.names.inputs.shadow.falloff
  }

  @available(*, deprecated, message: "use UsdLux.ShadowAPI.names.inputs.shadow.falloffGamma")
  static var inputsShadowFalloffGamma: Tf.Token
  {
    UsdLux.ShadowAPI.names.inputs.shadow.falloffGamma
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.cone.angle")
  static var inputsShapingConeAngle: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.cone.angle
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.cone.softness")
  static var inputsShapingConeSoftness: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.cone.softness
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.focus")
  static var inputsShapingFocus: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.focus
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.focusTint")
  static var inputsShapingFocusTint: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.focusTint
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.ies.angleScale")
  static var inputsShapingIesAngleScale: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.ies.angleScale
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.ies.file")
  static var inputsShapingIesFile: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.ies.file
  }

  @available(*, deprecated, message: "use UsdLux.ShapingAPI.names.inputs.shaping.ies.normalize")
  static var inputsShapingIesNormalize: Tf.Token
  {
    UsdLux.ShapingAPI.names.inputs.shaping.ies.normalize
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.inputs.specular")
  static var inputsSpecular: Tf.Token
  {
    UsdLux.LightAPI.names.inputs.specular
  }

  @available(*, deprecated, message: "use UsdLux.RectLight.names.inputs.texture.file")
  static var inputsTextureFile: Tf.Token
  {
    UsdLux.RectLight.names.inputs.texture.file
  }

  @available(*, deprecated, message: "use UsdLux.DomeLight.names.inputs.texture.format")
  static var inputsTextureFormat: Tf.Token
  {
    UsdLux.DomeLight.names.inputs.texture.format
  }

  @available(*, deprecated, message: "use UsdLux.RectLight.names.inputs.width")
  static var inputsWidth: Tf.Token
  {
    UsdLux.RectLight.names.inputs.width
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.light.filters")
  static var lightFilters: Tf.Token
  {
    UsdLux.LightAPI.names.light.filters
  }

  @available(*, deprecated, message: "use UsdLux.LightFilter.names.lightFilter.shaderId")
  static var lightFilterShaderId: Tf.Token
  {
    UsdLux.LightFilter.names.lightFilter.shaderId
  }

  @available(*, deprecated, message: "use UsdLux.LightListAPI.names.lightList.cacheBehavior")
  static var lightListCacheBehavior: Tf.Token
  {
    UsdLux.LightListAPI.names.lightList.cacheBehavior
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.light.materialSyncMode")
  static var lightMaterialSyncMode: Tf.Token
  {
    UsdLux.LightAPI.names.light.materialSyncMode
  }

  @available(*, deprecated, message: "use UsdLux.LightAPI.names.light.shaderId")
  static var lightShaderId: Tf.Token
  {
    UsdLux.LightAPI.names.light.shaderId
  }

  @available(*, deprecated, message: "use UsdShade.NodeDefAPI.names.info.id")
  static var infoId: Tf.Token
  {
    UsdShade.NodeDefAPI.names.info.id
  }

  @available(*, deprecated, message: "use UsdShade.NodeDefAPI.names.info.implementationSource")
  static var infoImplementationSource: Tf.Token
  {
    UsdShade.NodeDefAPI.names.info.implementationSource
  }

  @available(*, deprecated, message: "use UsdShade.Material.names.outputs.displacement")
  static var outputsDisplacement: Tf.Token
  {
    UsdShade.Material.names.outputs.displacement
  }

  @available(*, deprecated, message: "use UsdShade.Material.names.outputs.surface")
  static var outputsSurface: Tf.Token
  {
    UsdShade.Material.names.outputs.surface
  }

  @available(*, deprecated, message: "use UsdShade.Material.names.outputs.volume")
  static var outputsVolume: Tf.Token
  {
    UsdShade.Material.names.outputs.volume
  }
}
