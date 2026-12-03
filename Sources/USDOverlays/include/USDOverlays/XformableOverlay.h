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

#ifndef SWIFTUSD_SWIFTOVERLAY_XFORMABLE_OVERLAY_H
#define SWIFTUSD_SWIFTOVERLAY_XFORMABLE_OVERLAY_H

#include "Usd/prim.h"
#include "UsdGeom/camera.h"
#include "UsdGeom/capsule.h"
#include "UsdGeom/cone.h"
#include "UsdGeom/cube.h"
#include "UsdGeom/curves.h"
#include "UsdGeom/cylinder.h"
#include "UsdGeom/mesh.h"
#include "UsdGeom/plane.h"
#include "UsdGeom/sphere.h"
#include "UsdGeom/xform.h"
#include "UsdGeom/xformable.h"
#include "UsdGeom/xformOp.h"
#include "UsdLux/cylinderLight.h"
#include "UsdLux/diskLight.h"
#include "UsdLux/distantLight.h"
#include "UsdLux/domeLight.h"
#include "UsdLux/geometryLight.h"
#include "UsdLux/portalLight.h"
#include "UsdLux/rectLight.h"
#include "UsdLux/sphereLight.h"
#include "Tf/token.h"
#include "pxr/pxrns.h"

/// On Linux with Swift 6.1+, `self` triggers a ClangImporter bug where the member
/// is reported as an "ambiguous use" with two identical `__ObjC` candidates pointing
/// at the same declaration.
///
/// To avoid Swift ever performing inherited-member lookup for these methods,
/// every `Add*Op` call is made from C++, inside this overlay.
namespace Overlay
{
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addXformOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Type opType, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);

  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addTranslateOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);

  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addScaleOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);

  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateXOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);

  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateYOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);

  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomXformable &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCamera &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCapsule &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCone &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCube &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCurves &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomCylinder &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomMesh &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomPlane &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomSphere &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdGeomXform &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxCylinderLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxDiskLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxDistantLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxDomeLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxGeometryLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxPortalLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxRectLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
  PXR_NS::UsdGeomXformOp addRotateZOp(const PXR_NS::UsdLuxSphereLight &schema, PXR_NS::UsdGeomXformOp::Precision precision, const PXR_NS::TfToken &opSuffix, bool isInverseOp);
}  // namespace Overlay

#endif  // SWIFTUSD_SWIFTOVERLAY_XFORMABLE_OVERLAY_H
