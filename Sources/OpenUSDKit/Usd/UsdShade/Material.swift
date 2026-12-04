/* ----------------------------------------------------------------
 * :: :  M  E  T  A  V  E  R  S  E  :                            ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org/license.
 *
 *                                        Copyright (C) 2016 Pixar.
 *         Copyright (C) 2024 Wabi Foundation. All Rights Reserved.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

#if canImport(UsdShade)
  import UsdShade
#else
  import OpenUSD
#endif

public extension UsdShade.Material
{
  @discardableResult
  func createSurfaceOutput(renderContext: Tf.Token) -> UsdShade.Output
  {
    CreateSurfaceOutput(renderContext)
  }

  @_disfavoredOverload
  @discardableResult
  func createSurfaceOutput(renderContext: UsdShade.Tokens = .universalRenderContext) -> UsdShade.Output
  {
    createSurfaceOutput(renderContext: renderContext.getToken())
  }
}
