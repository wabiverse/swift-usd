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

#if canImport(UsdGeom)
  import UsdGeom
#else
  import OpenUSD
#endif

public extension UsdGeom.Curves
{
  func getCurveVertexCountsAttr() -> Usd.Attribute
  {
    GetCurveVertexCountsAttr()
  }

  @discardableResult
  func createCurveVertexCountsAttr(_ defaultValue: Vt.Value = Vt.Value(),
                                   writeSparsely: Bool = false) -> Usd.Attribute
  {
    CreateCurveVertexCountsAttr(defaultValue, writeSparsely)
  }

  func getWidthsAttr() -> Usd.Attribute
  {
    GetWidthsAttr()
  }

  @discardableResult
  func createWidthsAttr(_ defaultValue: Vt.Value = Vt.Value(),
                               writeSparsely: Bool = false) -> Usd.Attribute
  {
    CreateWidthsAttr(defaultValue, writeSparsely)
  }

  func getWidthsInterpolation() -> Tf.Token
  {
    GetWidthsInterpolation()
  }

  @discardableResult
  mutating func setWidthsInterpolation(_ interpolation: Tf.Token) -> Bool
  {
    SetWidthsInterpolation(interpolation)
  }

  static func computeExtent(points: Vt.Vec3fArray,
                            widths: Vt.FloatArray,
                            extent: inout Vt.Vec3fArray) -> Bool
  {
    UsdGeom.Curves.ComputeExtent(points, widths, &extent)
  }

  static func computeExtent(points: Vt.Vec3fArray,
                            widths: Vt.FloatArray,
                            transform: Gf.Matrix4d,
                            extent: inout Vt.Vec3fArray) -> Bool
  {
    UsdGeom.Curves.ComputeExtent(points, widths, transform, &extent)
  }

  func getCurveCount(timeCode: Usd.TimeCode = Usd.TimeCode.Default()) -> Int
  {
    Int(GetCurveCount(timeCode))
  }
}
