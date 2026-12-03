/* ----------------------------------------------------------------
 * :: :  O  P  E  N  U  S  D  :                                  ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org/license.
 *
 *                   Copyright (C) 2016 Pixar. All Rights Reserved.
 *                              Copyright (C) 2024 Wabi Foundation.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

#include "USDOverlays/XformableOverlay.h"

namespace Overlay
{
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddXformOp(opType, precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddTranslateOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddScaleOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateXOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateYOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp)
  {
    return schema.AddRotateZOp(precision, opSuffix, isInverseOp);
  }
}  // namespace Overlay
