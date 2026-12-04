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
  import Gf
  import Tf
  import Usd
  import UsdGeom
#else
  import OpenUSD
#endif

public extension UsdGeom.XformableSchema
{
  /// Adds a transform on top of the ones the prim has, it is applied before them.
  @discardableResult
  func addXformOp(type: UsdGeomXformOp.`Type`,
                  precision: UsdGeomXformOp.Precision = .double,
                  suffix: Tf.Token = Tf.Token(),
                  invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddXformOp(type, precision, suffix, invert)
  }

  @discardableResult
  func addTranslateOp(precision: UsdGeomXformOp.Precision = .double,
                      suffix: Tf.Token = Tf.Token(),
                      invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddTranslateOp(precision, suffix, invert)
  }

  @discardableResult
  func addScaleOp(precision: UsdGeomXformOp.Precision = .float,
                  suffix: Tf.Token = Tf.Token(),
                  invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddScaleOp(precision, suffix, invert)
  }

  @discardableResult
  func addRotateXOp(precision: UsdGeomXformOp.Precision = .float,
                    suffix: Tf.Token = Tf.Token(),
                    invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddRotateXOp(precision, suffix, invert)
  }

  @discardableResult
  func addRotateYOp(precision: UsdGeomXformOp.Precision = .float,
                    suffix: Tf.Token = Tf.Token(),
                    invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddRotateYOp(precision, suffix, invert)
  }

  @discardableResult
  func addRotateZOp(precision: UsdGeomXformOp.Precision = .float,
                    suffix: Tf.Token = Tf.Token(),
                    invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddRotateZOp(precision, suffix, invert)
  }

  @discardableResult
  func addRotateXYZOp(precision: UsdGeomXformOp.Precision = .float,
                      suffix: Tf.Token = Tf.Token(),
                      invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddRotateXYZOp(precision, suffix, invert)
  }

  @discardableResult
  func addOrientOp(precision: UsdGeomXformOp.Precision = .float,
                   suffix: Tf.Token = Tf.Token(),
                   invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddOrientOp(precision, suffix, invert)
  }

  @discardableResult
  func addTransformOp(precision: UsdGeomXformOp.Precision = .double,
                      suffix: Tf.Token = Tf.Token(),
                      invert: Bool = false) -> UsdGeomXformOp
  {
    UsdGeom.Xformable(prim).AddTransformOp(precision, suffix, invert)
  }

  /// Where the prim is in its parent's space, at a time.
  func localTransformation(at time: Usd.TimeCode = .Default()) -> Gf.Matrix4d
  {
    var matrix = Gf.Matrix4d(1)
    var resets = false
    _ = UsdGeom.Xformable(prim).GetLocalTransformation(&matrix, &resets, time)

    return matrix
  }

  /// Where the prim is in the world, at a time.
  func localToWorldTransform(at time: Usd.TimeCode = .Default()) -> Gf.Matrix4d
  {
    UsdGeom.Imageable(prim).ComputeLocalToWorldTransform(time)
  }
}
