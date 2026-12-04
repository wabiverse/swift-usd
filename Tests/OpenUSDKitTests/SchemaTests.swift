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

import XCTest
@testable import OpenUSDKit

final class SchemaTests: XCTestCase
{
  func testUsdColorSpaceAPI()
  {
    SchemaCheck.run(Usd.ColorSpaceAPI.self)
    {
      $1.add($0.names.colorSpace.name, $0.colorSpace.name)
    }
  }

  func testUsdColorSpaceDefinitionAPI()
  {
    SchemaCheck.run(Usd.ColorSpaceDefinitionAPI.self)
    {
      $1.add($0.names.name, $0.name)
      $1.add($0.names.redChroma, $0.redChroma)
      $1.add($0.names.greenChroma, $0.greenChroma)
      $1.add($0.names.blueChroma, $0.blueChroma)
      $1.add($0.names.whitePoint, $0.whitePoint)
      $1.add($0.names.gamma, $0.gamma)
      $1.add($0.names.linearBias, $0.linearBias)
    }
  }

  func testUsdCollectionAPI()
  {
    SchemaCheck.run(Usd.CollectionAPI.self)
    {
      $1.add($0.names.expansionRule, $0.expansionRule)
      $1.add($0.names.includeRoot, $0.includeRoot)
      $1.add($0.names.includes, $0.includes)
      $1.add($0.names.excludes, $0.excludes)
      $1.add($0.names.membershipExpression, $0.membershipExpression)
      $1.add($0.names.mode, $0.mode)
      $1.add($0.names.collection, nil)
    }
  }

  func testUsdGeomVisibilityAPI()
  {
    SchemaCheck.run(UsdGeom.VisibilityAPI.self)
    {
      $1.add($0.names.guideVisibility, $0.guideVisibility)
      $1.add($0.names.proxyVisibility, $0.proxyVisibility)
      $1.add($0.names.renderVisibility, $0.renderVisibility)
    }
  }

  func testUsdGeomScope()
  {
    SchemaCheck.run(UsdGeom.Scope.self)
    {
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomXform()
  {
    SchemaCheck.run(UsdGeom.Xform.self)
    {
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCube()
  {
    SchemaCheck.run(UsdGeom.Cube.self)
    {
      $1.add($0.names.size, $0.size)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomSphere()
  {
    SchemaCheck.run(UsdGeom.Sphere.self)
    {
      $1.add($0.names.radius, $0.radius)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCylinder()
  {
    SchemaCheck.run(UsdGeom.Cylinder.self)
    {
      $1.add($0.names.height, $0.height)
      $1.add($0.names.radius, $0.radius)
      $1.add($0.names.axis, $0.axis)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCapsule()
  {
    SchemaCheck.run(UsdGeom.Capsule.self)
    {
      $1.add($0.names.height, $0.height)
      $1.add($0.names.radius, $0.radius)
      $1.add($0.names.axis, $0.axis)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCone()
  {
    SchemaCheck.run(UsdGeom.Cone.self)
    {
      $1.add($0.names.height, $0.height)
      $1.add($0.names.radius, $0.radius)
      $1.add($0.names.axis, $0.axis)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCylinder_1()
  {
    SchemaCheck.run(UsdGeom.Cylinder_1.self)
    {
      $1.add($0.names.height, $0.height)
      $1.add($0.names.radiusTop, $0.radiusTop)
      $1.add($0.names.radiusBottom, $0.radiusBottom)
      $1.add($0.names.axis, $0.axis)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCapsule_1()
  {
    SchemaCheck.run(UsdGeom.Capsule_1.self)
    {
      $1.add($0.names.height, $0.height)
      $1.add($0.names.radiusTop, $0.radiusTop)
      $1.add($0.names.radiusBottom, $0.radiusBottom)
      $1.add($0.names.axis, $0.axis)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomPlane()
  {
    SchemaCheck.run(UsdGeom.Plane.self)
    {
      $1.add($0.names.doubleSided, $0.doubleSided, overridden: true)
      $1.add($0.names.width, $0.width)
      $1.add($0.names.length, $0.length)
      $1.add($0.names.axis, $0.axis)
      $1.add($0.names.extent, $0.extent, overridden: true)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomMesh()
  {
    SchemaCheck.run(UsdGeom.Mesh.self)
    {
      $1.add($0.names.faceVertexIndices, $0.faceVertexIndices)
      $1.add($0.names.faceVertexCounts, $0.faceVertexCounts)
      $1.add($0.names.subdivisionScheme, $0.subdivisionScheme)
      $1.add($0.names.interpolateBoundary, $0.interpolateBoundary)
      $1.add($0.names.faceVaryingLinearInterpolation, $0.faceVaryingLinearInterpolation)
      $1.add($0.names.triangleSubdivisionRule, $0.triangleSubdivisionRule)
      $1.add($0.names.holeIndices, $0.holeIndices)
      $1.add($0.names.cornerIndices, $0.cornerIndices)
      $1.add($0.names.cornerSharpnesses, $0.cornerSharpnesses)
      $1.add($0.names.creaseIndices, $0.creaseIndices)
      $1.add($0.names.creaseLengths, $0.creaseLengths)
      $1.add($0.names.creaseSharpnesses, $0.creaseSharpnesses)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomTetMesh()
  {
    SchemaCheck.run(UsdGeom.TetMesh.self)
    {
      $1.add($0.names.tetVertexIndices, $0.tetVertexIndices)
      $1.add($0.names.surfaceFaceVertexIndices, $0.surfaceFaceVertexIndices)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomSubset()
  {
    SchemaCheck.run(UsdGeom.Subset.self)
    {
      $1.add($0.names.elementType, $0.elementType)
      $1.add($0.names.indices, $0.indices)
      $1.add($0.names.familyName, $0.familyName)
    }
  }

  func testUsdGeomNurbsPatch()
  {
    SchemaCheck.run(UsdGeom.NurbsPatch.self)
    {
      $1.add($0.names.uVertexCount, $0.uVertexCount)
      $1.add($0.names.vVertexCount, $0.vVertexCount)
      $1.add($0.names.uOrder, $0.uOrder)
      $1.add($0.names.vOrder, $0.vOrder)
      $1.add($0.names.uKnots, $0.uKnots)
      $1.add($0.names.vKnots, $0.vKnots)
      $1.add($0.names.uForm, $0.uForm)
      $1.add($0.names.vForm, $0.vForm)
      $1.add($0.names.uRange, $0.uRange)
      $1.add($0.names.vRange, $0.vRange)
      $1.add($0.names.pointWeights, $0.pointWeights)
      $1.add($0.names.trimCurve.counts, $0.trimCurve.counts)
      $1.add($0.names.trimCurve.orders, $0.trimCurve.orders)
      $1.add($0.names.trimCurve.vertexCounts, $0.trimCurve.vertexCounts)
      $1.add($0.names.trimCurve.knots, $0.trimCurve.knots)
      $1.add($0.names.trimCurve.ranges, $0.trimCurve.ranges)
      $1.add($0.names.trimCurve.points, $0.trimCurve.points)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomBasisCurves()
  {
    SchemaCheck.run(UsdGeom.BasisCurves.self)
    {
      $1.add($0.names.type, $0.type)
      $1.add($0.names.basis, $0.basis)
      $1.add($0.names.wrap, $0.wrap)
      $1.add($0.names.curveVertexCounts, $0.curveVertexCounts)
      $1.add($0.names.widths, $0.widths)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomNurbsCurves()
  {
    SchemaCheck.run(UsdGeom.NurbsCurves.self)
    {
      $1.add($0.names.order, $0.order)
      $1.add($0.names.knots, $0.knots)
      $1.add($0.names.ranges, $0.ranges)
      $1.add($0.names.pointWeights, $0.pointWeights)
      $1.add($0.names.curveVertexCounts, $0.curveVertexCounts)
      $1.add($0.names.widths, $0.widths)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomPoints()
  {
    SchemaCheck.run(UsdGeom.Points.self)
    {
      $1.add($0.names.widths, $0.widths)
      $1.add($0.names.ids, $0.ids)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomPointInstancer()
  {
    SchemaCheck.run(UsdGeom.PointInstancer.self)
    {
      $1.add($0.names.prototypes, $0.prototypes)
      $1.add($0.names.protoIndices, $0.protoIndices)
      $1.add($0.names.ids, $0.ids)
      $1.add($0.names.positions, $0.positions)
      $1.add($0.names.orientations, $0.orientations)
      $1.add($0.names.orientationsf, $0.orientationsf)
      $1.add($0.names.scales, $0.scales)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.angularVelocities, $0.angularVelocities)
      $1.add($0.names.invisibleIds, $0.invisibleIds)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomCamera()
  {
    SchemaCheck.run(UsdGeom.Camera.self)
    {
      $1.add($0.names.projection, $0.projection)
      $1.add($0.names.horizontalAperture, $0.horizontalAperture)
      $1.add($0.names.verticalAperture, $0.verticalAperture)
      $1.add($0.names.horizontalApertureOffset, $0.horizontalApertureOffset)
      $1.add($0.names.verticalApertureOffset, $0.verticalApertureOffset)
      $1.add($0.names.focalLength, $0.focalLength)
      $1.add($0.names.clippingRange, $0.clippingRange)
      $1.add($0.names.clippingPlanes, $0.clippingPlanes)
      $1.add($0.names.fStop, $0.fStop)
      $1.add($0.names.focusDistance, $0.focusDistance)
      $1.add($0.names.stereoRole, $0.stereoRole)
      $1.add($0.names.shutter.open, $0.shutter.open)
      $1.add($0.names.shutter.close, $0.shutter.close)
      $1.add($0.names.exposure, $0.exposure)
      $1.add($0.names.exposure.iso, $0.exposure.iso)
      $1.add($0.names.exposure.time, $0.exposure.time)
      $1.add($0.names.exposure.fStop, $0.exposure.fStop)
      $1.add($0.names.exposure.responsivity, $0.exposure.responsivity)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomModelAPI()
  {
    SchemaCheck.run(UsdGeom.ModelAPI.self)
    {
      $1.add($0.names.model.drawMode, $0.model.drawMode)
      $1.add($0.names.model.applyDrawMode, $0.model.applyDrawMode)
      $1.add($0.names.model.drawModeColor, $0.model.drawModeColor)
      $1.add($0.names.model.cardGeometry, $0.model.cardGeometry)
      $1.add($0.names.model.cardVisibility, $0.model.cardVisibility)
      $1.add($0.names.model.cardTextureXPos, $0.model.cardTextureXPos)
      $1.add($0.names.model.cardTextureYPos, $0.model.cardTextureYPos)
      $1.add($0.names.model.cardTextureZPos, $0.model.cardTextureZPos)
      $1.add($0.names.model.cardTextureXNeg, $0.model.cardTextureXNeg)
      $1.add($0.names.model.cardTextureYNeg, $0.model.cardTextureYNeg)
      $1.add($0.names.model.cardTextureZNeg, $0.model.cardTextureZNeg)
    }
  }

  func testUsdGeomMotionAPI()
  {
    SchemaCheck.run(UsdGeom.MotionAPI.self)
    {
      $1.add($0.names.motion.blurScale, $0.motion.blurScale)
      $1.add($0.names.motion.velocityScale, $0.motion.velocityScale)
      $1.add($0.names.motion.nonlinearSampleCount, $0.motion.nonlinearSampleCount)
    }
  }

  func testUsdGeomHermiteCurves()
  {
    SchemaCheck.run(UsdGeom.HermiteCurves.self)
    {
      $1.add($0.names.tangents, $0.tangents)
      $1.add($0.names.curveVertexCounts, $0.curveVertexCounts)
      $1.add($0.names.widths, $0.widths)
      $1.add($0.names.points, $0.points)
      $1.add($0.names.velocities, $0.velocities)
      $1.add($0.names.accelerations, $0.accelerations)
      $1.add($0.names.normals, $0.normals)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdGeomBackPlateAPI()
  {
    SchemaCheck.run(UsdGeom.BackPlateAPI.self)
    {
      $1.add($0.names.scale.tweak, $0.scale.tweak)
      $1.add($0.names.rotateXYZ.tweak, $0.rotateXYZ.tweak)
      $1.add($0.names.translate.tweak, $0.translate.tweak)
      $1.add($0.names.image, $0.image)
      $1.add($0.names.alpha.image, $0.alpha.image)
      $1.add($0.names.depth.image, $0.depth.image)
      $1.add($0.names.depth.minOffset, $0.depth.minOffset)
      $1.add($0.names.depth.normalizingFactor, $0.depth.normalizingFactor)
      $1.add($0.names.depth.cameraSpaceOffset, $0.depth.cameraSpaceOffset)
      $1.add($0.names.luma.slope, $0.luma.slope)
      $1.add($0.names.luma.offset, $0.luma.offset)
      $1.add($0.names.luma.power, $0.luma.power)
      $1.add($0.names.plateVisibility, $0.plateVisibility)
    }
  }

  func testUsdHydraGenerativeProceduralAPI()
  {
    SchemaCheck.run(UsdHydra.GenerativeProceduralAPI.self)
    {
      $1.add($0.names.primvars.hdGp.proceduralType, $0.primvars.hdGp.proceduralType)
      $1.add($0.names.proceduralSystem, $0.proceduralSystem)
    }
  }

  func testUsdHydraRenderPassAPI()
  {
    SchemaCheck.run(UsdHydra.RenderPassAPI.self)
    {
      $1.add($0.names.hydra.rendererName, $0.hydra.rendererName)
    }
  }

  func testUsdHydraPrimAPI()
  {
    SchemaCheck.run(UsdHydra.PrimAPI.self)
    {
      $1.add($0.names.hydra.expandInstances, $0.hydra.expandInstances)
    }
  }

  func testUsdLodRootAPI()
  {
    SchemaCheck.run(UsdLod.RootAPI.self)
    {
      $1.add($0.names.lod.`default`.index, $0.lod.`default`.index)
      $1.add($0.names.lod.heuristics, $0.lod.heuristics)
    }
  }

  func testUsdLodOverrideAPI()
  {
    SchemaCheck.run(UsdLod.OverrideAPI.self)
    {
      $1.add($0.names.lod.override.mode, $0.lod.override.mode)
      $1.add($0.names.lod.override.index, $0.lod.override.index)
    }
  }

  func testUsdLodDistanceHeuristic()
  {
    SchemaCheck.run(UsdLod.DistanceHeuristic.self)
    {
      $1.add($0.names.center, $0.center)
      $1.add($0.names.boundingVolume, $0.boundingVolume)
      $1.add($0.names.thresholds, $0.thresholds)
      $1.add($0.names.blendThresholds, $0.blendThresholds)
      $1.add($0.names.lod.domain, $0.lod.domain)
    }
  }

  func testUsdLodScreenSizeHeuristic()
  {
    SchemaCheck.run(UsdLod.ScreenSizeHeuristic.self)
    {
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.boundingVolume, $0.boundingVolume)
      $1.add($0.names.projectionMethod, $0.projectionMethod)
      $1.add($0.names.thresholds, $0.thresholds)
      $1.add($0.names.blendThresholds, $0.blendThresholds)
      $1.add($0.names.lod.domain, $0.lod.domain)
    }
  }

  func testUsdLuxLightAPI()
  {
    SchemaCheck.run(UsdLux.LightAPI.self)
    {
      $1.add($0.names.light.shaderId, $0.light.shaderId)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxMeshLightAPI()
  {
    SchemaCheck.run(UsdLux.MeshLightAPI.self)
    {
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode, overridden: true)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxVolumeLightAPI()
  {
    SchemaCheck.run(UsdLux.VolumeLightAPI.self)
    {
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode, overridden: true)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxLightListAPI()
  {
    SchemaCheck.run(UsdLux.LightListAPI.self)
    {
      $1.add($0.names.lightList, $0.lightList)
      $1.add($0.names.lightList.cacheBehavior, $0.lightList.cacheBehavior)
    }
  }

  func testUsdLuxListAPI()
  {
    SchemaCheck.run(UsdLux.ListAPI.self)
    {
      $1.add($0.names.lightList, $0.lightList)
      $1.add($0.names.lightList.cacheBehavior, $0.lightList.cacheBehavior)
    }
  }

  func testUsdLuxShapingAPI()
  {
    SchemaCheck.run(UsdLux.ShapingAPI.self)
    {
      $1.add($0.names.inputs.shaping.focus, $0.inputs.shaping.focus)
      $1.add($0.names.inputs.shaping.focusTint, $0.inputs.shaping.focusTint)
      $1.add($0.names.inputs.shaping.cone.angle, $0.inputs.shaping.cone.angle)
      $1.add($0.names.inputs.shaping.cone.softness, $0.inputs.shaping.cone.softness)
      $1.add($0.names.inputs.shaping.ies.file, $0.inputs.shaping.ies.file)
      $1.add($0.names.inputs.shaping.ies.angleScale, $0.inputs.shaping.ies.angleScale)
      $1.add($0.names.inputs.shaping.ies.normalize, $0.inputs.shaping.ies.normalize)
    }
  }

  func testUsdLuxShadowAPI()
  {
    SchemaCheck.run(UsdLux.ShadowAPI.self)
    {
      $1.add($0.names.inputs.shadow.enable, $0.inputs.shadow.enable)
      $1.add($0.names.inputs.shadow.color, $0.inputs.shadow.color)
      $1.add($0.names.inputs.shadow.distance, $0.inputs.shadow.distance)
      $1.add($0.names.inputs.shadow.falloff, $0.inputs.shadow.falloff)
      $1.add($0.names.inputs.shadow.falloffGamma, $0.inputs.shadow.falloffGamma)
    }
  }

  func testUsdLuxLightFilter()
  {
    SchemaCheck.run(UsdLux.LightFilter.self)
    {
      $1.add($0.names.lightFilter.shaderId, $0.lightFilter.shaderId)
      $1.add($0.collection.filterLink.names.expansionRule, $0.collection.filterLink.expansionRule)
      $1.add($0.collection.filterLink.names.includeRoot, $0.collection.filterLink.includeRoot, overridden: true)
      $1.add($0.collection.filterLink.names.includes, $0.collection.filterLink.includes)
      $1.add($0.collection.filterLink.names.excludes, $0.collection.filterLink.excludes)
      $1.add($0.collection.filterLink.names.membershipExpression, $0.collection.filterLink.membershipExpression)
      $1.add($0.collection.filterLink.names.mode, $0.collection.filterLink.mode)
      $1.add($0.collection.filterLink.names.collection, nil)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdLuxDistantLight()
  {
    SchemaCheck.run(UsdLux.DistantLight.self)
    {
      $1.add($0.names.inputs.angle, $0.inputs.angle)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity, overridden: true)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxDiskLight()
  {
    SchemaCheck.run(UsdLux.DiskLight.self)
    {
      $1.add($0.names.inputs.radius, $0.inputs.radius)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxRectLight()
  {
    SchemaCheck.run(UsdLux.RectLight.self)
    {
      $1.add($0.names.inputs.width, $0.inputs.width)
      $1.add($0.names.inputs.height, $0.inputs.height)
      $1.add($0.names.inputs.texture.file, $0.inputs.texture.file)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxSphereLight()
  {
    SchemaCheck.run(UsdLux.SphereLight.self)
    {
      $1.add($0.names.inputs.radius, $0.inputs.radius)
      $1.add($0.names.treatAsPoint, $0.treatAsPoint)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxCylinderLight()
  {
    SchemaCheck.run(UsdLux.CylinderLight.self)
    {
      $1.add($0.names.inputs.length, $0.inputs.length)
      $1.add($0.names.inputs.radius, $0.inputs.radius)
      $1.add($0.names.treatAsLine, $0.treatAsLine)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxGeometryLight()
  {
    SchemaCheck.run(UsdLux.GeometryLight.self)
    {
      $1.add($0.names.geometry, $0.geometry)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxDomeLight()
  {
    SchemaCheck.run(UsdLux.DomeLight.self)
    {
      $1.add($0.names.inputs.texture.file, $0.inputs.texture.file)
      $1.add($0.names.inputs.texture.format, $0.inputs.texture.format)
      $1.add($0.names.portals, $0.portals)
      $1.add($0.names.guideRadius, $0.guideRadius)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxDomeLight_1()
  {
    SchemaCheck.run(UsdLux.DomeLight_1.self)
    {
      $1.add($0.names.inputs.texture.file, $0.inputs.texture.file)
      $1.add($0.names.inputs.texture.format, $0.inputs.texture.format)
      $1.add($0.names.portals, $0.portals)
      $1.add($0.names.guideRadius, $0.guideRadius)
      $1.add($0.names.poleAxis, $0.poleAxis)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxPortalLight()
  {
    SchemaCheck.run(UsdLux.PortalLight.self)
    {
      $1.add($0.names.inputs.width, $0.inputs.width)
      $1.add($0.names.inputs.height, $0.inputs.height)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.light.shaderId, $0.light.shaderId, overridden: true)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxPluginLight()
  {
    SchemaCheck.run(UsdLux.PluginLight.self)
    {
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.info.implementationSource, $0.info.implementationSource)
      $1.add($0.names.info.id, $0.info.id)
      $1.add($0.names.light.shaderId, $0.light.shaderId)
      $1.add($0.names.light.materialSyncMode, $0.light.materialSyncMode)
      $1.add($0.names.inputs.intensity, $0.inputs.intensity)
      $1.add($0.names.inputs.exposure, $0.inputs.exposure)
      $1.add($0.names.inputs.diffuse, $0.inputs.diffuse)
      $1.add($0.names.inputs.specular, $0.inputs.specular)
      $1.add($0.names.inputs.normalize, $0.inputs.normalize)
      $1.add($0.names.inputs.color, $0.inputs.color)
      $1.add($0.names.inputs.enableColorTemperature, $0.inputs.enableColorTemperature)
      $1.add($0.names.inputs.colorTemperature, $0.inputs.colorTemperature)
      $1.add($0.names.light.filters, $0.light.filters)
      $1.add($0.collection.lightLink.names.expansionRule, $0.collection.lightLink.expansionRule)
      $1.add($0.collection.lightLink.names.includeRoot, $0.collection.lightLink.includeRoot, overridden: true)
      $1.add($0.collection.lightLink.names.includes, $0.collection.lightLink.includes)
      $1.add($0.collection.lightLink.names.excludes, $0.collection.lightLink.excludes)
      $1.add($0.collection.lightLink.names.membershipExpression, $0.collection.lightLink.membershipExpression)
      $1.add($0.collection.lightLink.names.mode, $0.collection.lightLink.mode)
      $1.add($0.collection.lightLink.names.collection, nil)
      $1.add($0.collection.shadowLink.names.expansionRule, $0.collection.shadowLink.expansionRule)
      $1.add($0.collection.shadowLink.names.includeRoot, $0.collection.shadowLink.includeRoot, overridden: true)
      $1.add($0.collection.shadowLink.names.includes, $0.collection.shadowLink.includes)
      $1.add($0.collection.shadowLink.names.excludes, $0.collection.shadowLink.excludes)
      $1.add($0.collection.shadowLink.names.membershipExpression, $0.collection.shadowLink.membershipExpression)
      $1.add($0.collection.shadowLink.names.mode, $0.collection.shadowLink.mode)
      $1.add($0.collection.shadowLink.names.collection, nil)
    }
  }

  func testUsdLuxPluginLightFilter()
  {
    SchemaCheck.run(UsdLux.PluginLightFilter.self)
    {
      $1.add($0.names.lightFilter.shaderId, $0.lightFilter.shaderId)
      $1.add($0.collection.filterLink.names.expansionRule, $0.collection.filterLink.expansionRule)
      $1.add($0.collection.filterLink.names.includeRoot, $0.collection.filterLink.includeRoot, overridden: true)
      $1.add($0.collection.filterLink.names.includes, $0.collection.filterLink.includes)
      $1.add($0.collection.filterLink.names.excludes, $0.collection.filterLink.excludes)
      $1.add($0.collection.filterLink.names.membershipExpression, $0.collection.filterLink.membershipExpression)
      $1.add($0.collection.filterLink.names.mode, $0.collection.filterLink.mode)
      $1.add($0.collection.filterLink.names.collection, nil)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.info.implementationSource, $0.info.implementationSource)
      $1.add($0.names.info.id, $0.info.id)
    }
  }

  func testUsdMediaSpatialAudio()
  {
    SchemaCheck.run(UsdMedia.SpatialAudio.self)
    {
      $1.add($0.names.filePath, $0.filePath)
      $1.add($0.names.auralMode, $0.auralMode)
      $1.add($0.names.playbackMode, $0.playbackMode)
      $1.add($0.names.startTime, $0.startTime)
      $1.add($0.names.endTime, $0.endTime)
      $1.add($0.names.mediaOffset, $0.mediaOffset)
      $1.add($0.names.gain, $0.gain)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdMediaAssetPreviewsAPI()
  {
    SchemaCheck.run(UsdMedia.AssetPreviewsAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdMediaAuthorshipAPI()
  {
    SchemaCheck.run(UsdMedia.AuthorshipAPI.self)
    {
      $1.add($0.names.softwarePackage, $0.softwarePackage)
      $1.add($0.names.softwareVersion, $0.softwareVersion)
      $1.add($0.names.digitalSourceType, $0.digitalSourceType)
      $1.add($0.names.creator, $0.creator)
      $1.add($0.names.description, $0.description)
      $1.add($0.names.inputs, $0.inputs)
      $1.add($0.names.created, $0.created)
      $1.add($0.names.instanceID, $0.instanceID)
      $1.add($0.names.usageTerms, $0.usageTerms)
      $1.add($0.names.copyrightOwner, $0.copyrightOwner)
      $1.add($0.names.contact, $0.contact)
    }
  }

  func testUsdMtlxMaterialXConfigAPI()
  {
    SchemaCheck.run(UsdMtlx.MaterialXConfigAPI.self)
    {
      $1.add($0.names.config.mtlx.version, $0.config.mtlx.version)
    }
  }

  func testUsdPhysicsScene()
  {
    SchemaCheck.run(UsdPhysics.Scene.self)
    {
      $1.add($0.names.physics.gravityDirection, $0.physics.gravityDirection)
      $1.add($0.names.physics.gravityMagnitude, $0.physics.gravityMagnitude)
    }
  }

  func testUsdPhysicsRigidBodyAPI()
  {
    SchemaCheck.run(UsdPhysics.RigidBodyAPI.self)
    {
      $1.add($0.names.physics.rigidBodyEnabled, $0.physics.rigidBodyEnabled)
      $1.add($0.names.physics.kinematicEnabled, $0.physics.kinematicEnabled)
      $1.add($0.names.physics.simulationOwner, $0.physics.simulationOwner)
      $1.add($0.names.physics.startsAsleep, $0.physics.startsAsleep)
      $1.add($0.names.physics.velocity, $0.physics.velocity)
      $1.add($0.names.physics.angularVelocity, $0.physics.angularVelocity)
    }
  }

  func testUsdPhysicsMassAPI()
  {
    SchemaCheck.run(UsdPhysics.MassAPI.self)
    {
      $1.add($0.names.physics.mass, $0.physics.mass)
      $1.add($0.names.physics.density, $0.physics.density)
      $1.add($0.names.physics.centerOfMass, $0.physics.centerOfMass)
      $1.add($0.names.physics.diagonalInertia, $0.physics.diagonalInertia)
      $1.add($0.names.physics.principalAxes, $0.physics.principalAxes)
    }
  }

  func testUsdPhysicsCollisionAPI()
  {
    SchemaCheck.run(UsdPhysics.CollisionAPI.self)
    {
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.simulationOwner, $0.physics.simulationOwner)
    }
  }

  func testUsdPhysicsMeshCollisionAPI()
  {
    SchemaCheck.run(UsdPhysics.MeshCollisionAPI.self)
    {
      $1.add($0.names.physics.approximation, $0.physics.approximation)
    }
  }

  func testUsdPhysicsMaterialAPI()
  {
    SchemaCheck.run(UsdPhysics.MaterialAPI.self)
    {
      $1.add($0.names.physics.dynamicFriction, $0.physics.dynamicFriction)
      $1.add($0.names.physics.staticFriction, $0.physics.staticFriction)
      $1.add($0.names.physics.restitution, $0.physics.restitution)
      $1.add($0.names.physics.density, $0.physics.density)
    }
  }

  func testUsdPhysicsCollisionGroup()
  {
    SchemaCheck.run(UsdPhysics.CollisionGroup.self)
    {
      $1.add($0.names.physics.filteredGroups, $0.physics.filteredGroups)
      $1.add($0.names.physics.mergeGroup, $0.physics.mergeGroup)
      $1.add($0.names.physics.invertFilteredGroups, $0.physics.invertFilteredGroups)
      $1.add($0.collection.colliders.names.expansionRule, $0.collection.colliders.expansionRule)
      $1.add($0.collection.colliders.names.includeRoot, $0.collection.colliders.includeRoot)
      $1.add($0.collection.colliders.names.includes, $0.collection.colliders.includes)
      $1.add($0.collection.colliders.names.excludes, $0.collection.colliders.excludes)
      $1.add($0.collection.colliders.names.membershipExpression, $0.collection.colliders.membershipExpression)
      $1.add($0.collection.colliders.names.mode, $0.collection.colliders.mode)
      $1.add($0.collection.colliders.names.collection, nil)
    }
  }

  func testUsdPhysicsFilteredPairsAPI()
  {
    SchemaCheck.run(UsdPhysics.FilteredPairsAPI.self)
    {
      $1.add($0.names.physics.filteredPairs, $0.physics.filteredPairs)
    }
  }

  func testUsdPhysicsJoint()
  {
    SchemaCheck.run(UsdPhysics.Joint.self)
    {
      $1.add($0.names.physics.body0, $0.physics.body0)
      $1.add($0.names.physics.body1, $0.physics.body1)
      $1.add($0.names.physics.localPos0, $0.physics.localPos0)
      $1.add($0.names.physics.localRot0, $0.physics.localRot0)
      $1.add($0.names.physics.localPos1, $0.physics.localPos1)
      $1.add($0.names.physics.localRot1, $0.physics.localRot1)
      $1.add($0.names.physics.jointEnabled, $0.physics.jointEnabled)
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.excludeFromArticulation, $0.physics.excludeFromArticulation)
      $1.add($0.names.physics.breakForce, $0.physics.breakForce)
      $1.add($0.names.physics.breakTorque, $0.physics.breakTorque)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdPhysicsRevoluteJoint()
  {
    SchemaCheck.run(UsdPhysics.RevoluteJoint.self)
    {
      $1.add($0.names.physics.axis, $0.physics.axis)
      $1.add($0.names.physics.lowerLimit, $0.physics.lowerLimit)
      $1.add($0.names.physics.upperLimit, $0.physics.upperLimit)
      $1.add($0.names.physics.body0, $0.physics.body0)
      $1.add($0.names.physics.body1, $0.physics.body1)
      $1.add($0.names.physics.localPos0, $0.physics.localPos0)
      $1.add($0.names.physics.localRot0, $0.physics.localRot0)
      $1.add($0.names.physics.localPos1, $0.physics.localPos1)
      $1.add($0.names.physics.localRot1, $0.physics.localRot1)
      $1.add($0.names.physics.jointEnabled, $0.physics.jointEnabled)
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.excludeFromArticulation, $0.physics.excludeFromArticulation)
      $1.add($0.names.physics.breakForce, $0.physics.breakForce)
      $1.add($0.names.physics.breakTorque, $0.physics.breakTorque)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdPhysicsPrismaticJoint()
  {
    SchemaCheck.run(UsdPhysics.PrismaticJoint.self)
    {
      $1.add($0.names.physics.axis, $0.physics.axis)
      $1.add($0.names.physics.lowerLimit, $0.physics.lowerLimit)
      $1.add($0.names.physics.upperLimit, $0.physics.upperLimit)
      $1.add($0.names.physics.body0, $0.physics.body0)
      $1.add($0.names.physics.body1, $0.physics.body1)
      $1.add($0.names.physics.localPos0, $0.physics.localPos0)
      $1.add($0.names.physics.localRot0, $0.physics.localRot0)
      $1.add($0.names.physics.localPos1, $0.physics.localPos1)
      $1.add($0.names.physics.localRot1, $0.physics.localRot1)
      $1.add($0.names.physics.jointEnabled, $0.physics.jointEnabled)
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.excludeFromArticulation, $0.physics.excludeFromArticulation)
      $1.add($0.names.physics.breakForce, $0.physics.breakForce)
      $1.add($0.names.physics.breakTorque, $0.physics.breakTorque)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdPhysicsSphericalJoint()
  {
    SchemaCheck.run(UsdPhysics.SphericalJoint.self)
    {
      $1.add($0.names.physics.axis, $0.physics.axis)
      $1.add($0.names.physics.coneAngle0Limit, $0.physics.coneAngle0Limit)
      $1.add($0.names.physics.coneAngle1Limit, $0.physics.coneAngle1Limit)
      $1.add($0.names.physics.body0, $0.physics.body0)
      $1.add($0.names.physics.body1, $0.physics.body1)
      $1.add($0.names.physics.localPos0, $0.physics.localPos0)
      $1.add($0.names.physics.localRot0, $0.physics.localRot0)
      $1.add($0.names.physics.localPos1, $0.physics.localPos1)
      $1.add($0.names.physics.localRot1, $0.physics.localRot1)
      $1.add($0.names.physics.jointEnabled, $0.physics.jointEnabled)
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.excludeFromArticulation, $0.physics.excludeFromArticulation)
      $1.add($0.names.physics.breakForce, $0.physics.breakForce)
      $1.add($0.names.physics.breakTorque, $0.physics.breakTorque)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdPhysicsDistanceJoint()
  {
    SchemaCheck.run(UsdPhysics.DistanceJoint.self)
    {
      $1.add($0.names.physics.minDistance, $0.physics.minDistance)
      $1.add($0.names.physics.maxDistance, $0.physics.maxDistance)
      $1.add($0.names.physics.body0, $0.physics.body0)
      $1.add($0.names.physics.body1, $0.physics.body1)
      $1.add($0.names.physics.localPos0, $0.physics.localPos0)
      $1.add($0.names.physics.localRot0, $0.physics.localRot0)
      $1.add($0.names.physics.localPos1, $0.physics.localPos1)
      $1.add($0.names.physics.localRot1, $0.physics.localRot1)
      $1.add($0.names.physics.jointEnabled, $0.physics.jointEnabled)
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.excludeFromArticulation, $0.physics.excludeFromArticulation)
      $1.add($0.names.physics.breakForce, $0.physics.breakForce)
      $1.add($0.names.physics.breakTorque, $0.physics.breakTorque)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdPhysicsFixedJoint()
  {
    SchemaCheck.run(UsdPhysics.FixedJoint.self)
    {
      $1.add($0.names.physics.body0, $0.physics.body0)
      $1.add($0.names.physics.body1, $0.physics.body1)
      $1.add($0.names.physics.localPos0, $0.physics.localPos0)
      $1.add($0.names.physics.localRot0, $0.physics.localRot0)
      $1.add($0.names.physics.localPos1, $0.physics.localPos1)
      $1.add($0.names.physics.localRot1, $0.physics.localRot1)
      $1.add($0.names.physics.jointEnabled, $0.physics.jointEnabled)
      $1.add($0.names.physics.collisionEnabled, $0.physics.collisionEnabled)
      $1.add($0.names.physics.excludeFromArticulation, $0.physics.excludeFromArticulation)
      $1.add($0.names.physics.breakForce, $0.physics.breakForce)
      $1.add($0.names.physics.breakTorque, $0.physics.breakTorque)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdPhysicsLimitAPI()
  {
    SchemaCheck.run(UsdPhysics.LimitAPI.self)
    {
      $1.add($0.names.physics.low, $0.physics.low)
      $1.add($0.names.physics.high, $0.physics.high)
    }
  }

  func testUsdPhysicsDriveAPI()
  {
    SchemaCheck.run(UsdPhysics.DriveAPI.self)
    {
      $1.add($0.names.physics.type, $0.physics.type)
      $1.add($0.names.physics.maxForce, $0.physics.maxForce)
      $1.add($0.names.physics.targetPosition, $0.physics.targetPosition)
      $1.add($0.names.physics.targetVelocity, $0.physics.targetVelocity)
      $1.add($0.names.physics.damping, $0.physics.damping)
      $1.add($0.names.physics.stiffness, $0.physics.stiffness)
    }
  }

  func testUsdPhysicsArticulationRootAPI()
  {
    SchemaCheck.run(UsdPhysics.ArticulationRootAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdProcGenerativeProcedural()
  {
    SchemaCheck.run(UsdProc.GenerativeProcedural.self)
    {
      $1.add($0.names.proceduralSystem, $0.proceduralSystem)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdRenderSettings()
  {
    SchemaCheck.run(UsdRender.Settings.self)
    {
      $1.add($0.names.products, $0.products)
      $1.add($0.names.includedPurposes, $0.includedPurposes)
      $1.add($0.names.materialBindingPurposes, $0.materialBindingPurposes)
      $1.add($0.names.renderingColorSpace, $0.renderingColorSpace)
      $1.add($0.names.camera, $0.camera)
      $1.add($0.names.resolution, $0.resolution)
      $1.add($0.names.pixelAspectRatio, $0.pixelAspectRatio)
      $1.add($0.names.aspectRatioConformPolicy, $0.aspectRatioConformPolicy)
      $1.add($0.names.dataWindowNDC, $0.dataWindowNDC)
      $1.add($0.names.instantaneousShutter, $0.instantaneousShutter)
      $1.add($0.names.disableMotionBlur, $0.disableMotionBlur)
      $1.add($0.names.disableDepthOfField, $0.disableDepthOfField)
    }
  }

  func testUsdRenderVar()
  {
    SchemaCheck.run(UsdRender.Var.self)
    {
      $1.add($0.names.dataType, $0.dataType)
      $1.add($0.names.sourceName, $0.sourceName)
      $1.add($0.names.sourceType, $0.sourceType)
    }
  }

  func testUsdRenderProduct()
  {
    SchemaCheck.run(UsdRender.Product.self)
    {
      $1.add($0.names.productType, $0.productType)
      $1.add($0.names.productName, $0.productName)
      $1.add($0.names.orderedVars, $0.orderedVars)
      $1.add($0.names.camera, $0.camera)
      $1.add($0.names.resolution, $0.resolution)
      $1.add($0.names.pixelAspectRatio, $0.pixelAspectRatio)
      $1.add($0.names.aspectRatioConformPolicy, $0.aspectRatioConformPolicy)
      $1.add($0.names.dataWindowNDC, $0.dataWindowNDC)
      $1.add($0.names.instantaneousShutter, $0.instantaneousShutter)
      $1.add($0.names.disableMotionBlur, $0.disableMotionBlur)
      $1.add($0.names.disableDepthOfField, $0.disableDepthOfField)
    }
  }

  func testUsdRenderPass()
  {
    SchemaCheck.run(UsdRender.Pass.self)
    {
      $1.add($0.names.passType, $0.passType)
      $1.add($0.names.command, $0.command)
      $1.add($0.names.renderSource, $0.renderSource)
      $1.add($0.names.inputPasses, $0.inputPasses)
      $1.add($0.names.fileName, $0.fileName)
      $1.add($0.collection.renderVisibility.names.expansionRule, $0.collection.renderVisibility.expansionRule)
      $1.add($0.collection.renderVisibility.names.includeRoot, $0.collection.renderVisibility.includeRoot, overridden: true)
      $1.add($0.collection.renderVisibility.names.includes, $0.collection.renderVisibility.includes)
      $1.add($0.collection.renderVisibility.names.excludes, $0.collection.renderVisibility.excludes)
      $1.add($0.collection.renderVisibility.names.membershipExpression, $0.collection.renderVisibility.membershipExpression)
      $1.add($0.collection.renderVisibility.names.mode, $0.collection.renderVisibility.mode)
      $1.add($0.collection.renderVisibility.names.collection, nil)
      $1.add($0.collection.cameraVisibility.names.expansionRule, $0.collection.cameraVisibility.expansionRule)
      $1.add($0.collection.cameraVisibility.names.includeRoot, $0.collection.cameraVisibility.includeRoot, overridden: true)
      $1.add($0.collection.cameraVisibility.names.includes, $0.collection.cameraVisibility.includes)
      $1.add($0.collection.cameraVisibility.names.excludes, $0.collection.cameraVisibility.excludes)
      $1.add($0.collection.cameraVisibility.names.membershipExpression, $0.collection.cameraVisibility.membershipExpression)
      $1.add($0.collection.cameraVisibility.names.mode, $0.collection.cameraVisibility.mode)
      $1.add($0.collection.cameraVisibility.names.collection, nil)
      $1.add($0.collection.prune.names.expansionRule, $0.collection.prune.expansionRule)
      $1.add($0.collection.prune.names.includeRoot, $0.collection.prune.includeRoot)
      $1.add($0.collection.prune.names.includes, $0.collection.prune.includes)
      $1.add($0.collection.prune.names.excludes, $0.collection.prune.excludes)
      $1.add($0.collection.prune.names.membershipExpression, $0.collection.prune.membershipExpression)
      $1.add($0.collection.prune.names.mode, $0.collection.prune.mode)
      $1.add($0.collection.prune.names.collection, nil)
      $1.add($0.collection.matte.names.expansionRule, $0.collection.matte.expansionRule)
      $1.add($0.collection.matte.names.includeRoot, $0.collection.matte.includeRoot)
      $1.add($0.collection.matte.names.includes, $0.collection.matte.includes)
      $1.add($0.collection.matte.names.excludes, $0.collection.matte.excludes)
      $1.add($0.collection.matte.names.membershipExpression, $0.collection.matte.membershipExpression)
      $1.add($0.collection.matte.names.mode, $0.collection.matte.mode)
      $1.add($0.collection.matte.names.collection, nil)
    }
  }

  func testUsdRiStatementsAPI()
  {
    SchemaCheck.run(UsdRi.StatementsAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdRiMaterialAPI()
  {
    SchemaCheck.run(UsdRi.MaterialAPI.self)
    {
      $1.add($0.names.outputs.ri.surface, $0.outputs.ri.surface)
      $1.add($0.names.outputs.ri.displacement, $0.outputs.ri.displacement)
      $1.add($0.names.outputs.ri.volume, $0.outputs.ri.volume)
    }
  }

  func testUsdRiSplineAPI()
  {
    SchemaCheck.run(UsdRi.SplineAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdSemanticsLabelsAPI()
  {
    SchemaCheck.run(UsdSemantics.LabelsAPI.self)
    {
      $1.add($0.names.labels, $0.labels)
    }
  }

  func testUsdShadeNodeGraph()
  {
    SchemaCheck.run(UsdShade.NodeGraph.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdShadeMaterial()
  {
    SchemaCheck.run(UsdShade.Material.self)
    {
      $1.add($0.names.outputs.surface, $0.outputs.surface)
      $1.add($0.names.outputs.displacement, $0.outputs.displacement)
      $1.add($0.names.outputs.volume, $0.outputs.volume)
    }
  }

  func testUsdShadeShader()
  {
    SchemaCheck.run(UsdShade.Shader.self)
    {
      $1.add($0.names.info.implementationSource, $0.info.implementationSource)
      $1.add($0.names.info.id, $0.info.id)
    }
  }

  func testUsdShadeNodeDefAPI()
  {
    SchemaCheck.run(UsdShade.NodeDefAPI.self)
    {
      $1.add($0.names.info.implementationSource, $0.info.implementationSource)
      $1.add($0.names.info.id, $0.info.id)
    }
  }

  func testUsdShadeMaterialBindingAPI()
  {
    SchemaCheck.run(UsdShade.MaterialBindingAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdShadeCoordSysAPI()
  {
    SchemaCheck.run(UsdShade.CoordSysAPI.self)
    {
      $1.add($0.names.binding, $0.binding)
    }
  }

  func testUsdSkelRoot()
  {
    SchemaCheck.run(UsdSkel.Root.self)
    {
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdSkelSkeleton()
  {
    SchemaCheck.run(UsdSkel.Skeleton.self)
    {
      $1.add($0.names.joints, $0.joints)
      $1.add($0.names.jointNames, $0.jointNames)
      $1.add($0.names.bindTransforms, $0.bindTransforms)
      $1.add($0.names.restTransforms, $0.restTransforms)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdSkelAnimation()
  {
    SchemaCheck.run(UsdSkel.Animation.self)
    {
      $1.add($0.names.joints, $0.joints)
      $1.add($0.names.translations, $0.translations)
      $1.add($0.names.rotations, $0.rotations)
      $1.add($0.names.scales, $0.scales)
      $1.add($0.names.blendShapes, $0.blendShapes)
      $1.add($0.names.blendShapeWeights, $0.blendShapeWeights)
    }
  }

  func testUsdSkelBindingAPI()
  {
    SchemaCheck.run(UsdSkel.BindingAPI.self)
    {
      $1.add($0.names.skel.animationSource, $0.skel.animationSource)
      $1.add($0.names.skel.skeleton, $0.skel.skeleton)
      $1.add($0.names.primvars.skel.skinningMethod, $0.primvars.skel.skinningMethod)
      $1.add($0.names.primvars.skel.geomBindTransform, $0.primvars.skel.geomBindTransform)
      $1.add($0.names.skel.joints, $0.skel.joints)
      $1.add($0.names.primvars.skel.jointIndices, $0.primvars.skel.jointIndices)
      $1.add($0.names.primvars.skel.jointWeights, $0.primvars.skel.jointWeights)
      $1.add($0.names.skel.blendShapes, $0.skel.blendShapes)
      $1.add($0.names.skel.blendShapeTargets, $0.skel.blendShapeTargets)
    }
  }

  func testUsdSkelBlendShape()
  {
    SchemaCheck.run(UsdSkel.BlendShape.self)
    {
      $1.add($0.names.offsets, $0.offsets)
      $1.add($0.names.normalOffsets, $0.normalOffsets)
      $1.add($0.names.pointIndices, $0.pointIndices)
    }
  }

  func testUsdUINodeGraphNodeAPI()
  {
    SchemaCheck.run(UsdUI.NodeGraphNodeAPI.self)
    {
      $1.add($0.names.ui.nodegraph.node.pos, $0.ui.nodegraph.node.pos)
      $1.add($0.names.ui.nodegraph.node.stackingOrder, $0.ui.nodegraph.node.stackingOrder)
      $1.add($0.names.ui.nodegraph.node.displayColor, $0.ui.nodegraph.node.displayColor)
      $1.add($0.names.ui.nodegraph.node.icon, $0.ui.nodegraph.node.icon)
      $1.add($0.names.ui.nodegraph.node.expansionState, $0.ui.nodegraph.node.expansionState)
      $1.add($0.names.ui.nodegraph.node.size, $0.ui.nodegraph.node.size)
      $1.add($0.names.ui.nodegraph.node.docURI, $0.ui.nodegraph.node.docURI)
    }
  }

  func testUsdUISceneGraphPrimAPI()
  {
    SchemaCheck.run(UsdUI.SceneGraphPrimAPI.self)
    {
      $1.add($0.names.ui.displayName, $0.ui.displayName)
      $1.add($0.names.ui.displayGroup, $0.ui.displayGroup)
    }
  }

  func testUsdUIBackdrop()
  {
    SchemaCheck.run(UsdUI.Backdrop.self)
    {
      $1.add($0.names.ui.description, $0.ui.description)
    }
  }

  func testUsdUIAccessibilityAPI()
  {
    SchemaCheck.run(UsdUI.AccessibilityAPI.self)
    {
      $1.add($0.names.label, $0.label)
      $1.add($0.names.description, $0.description)
      $1.add($0.names.priority, $0.priority)
    }
  }

  func testUsdVolVolume()
  {
    SchemaCheck.run(UsdVol.Volume.self)
    {
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdVolField3DAsset()
  {
    SchemaCheck.run(UsdVol.Field3DAsset.self)
    {
      $1.add($0.names.fieldDataType, $0.fieldDataType, overridden: true)
      $1.add($0.names.fieldPurpose, $0.fieldPurpose)
      $1.add($0.names.filePath, $0.filePath)
      $1.add($0.names.fieldName, $0.fieldName)
      $1.add($0.names.fieldIndex, $0.fieldIndex)
      $1.add($0.names.vectorDataRoleHint, $0.vectorDataRoleHint)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdVolOpenVDBAsset()
  {
    SchemaCheck.run(UsdVol.OpenVDBAsset.self)
    {
      $1.add($0.names.fieldDataType, $0.fieldDataType, overridden: true)
      $1.add($0.names.fieldClass, $0.fieldClass)
      $1.add($0.names.filePath, $0.filePath)
      $1.add($0.names.fieldName, $0.fieldName)
      $1.add($0.names.fieldIndex, $0.fieldIndex)
      $1.add($0.names.vectorDataRoleHint, $0.vectorDataRoleHint)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdVolParticleField()
  {
    SchemaCheck.run(UsdVol.ParticleField.self)
    {
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
    }
  }

  func testUsdVolParticleFieldPositionBaseAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldPositionBaseAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdVolParticleFieldPositionAttributeAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldPositionAttributeAPI.self)
    {
      $1.add($0.names.positions, $0.positions)
      $1.add($0.names.positionsh, $0.positionsh)
    }
  }

  func testUsdVolParticleFieldOrientationAttributeAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldOrientationAttributeAPI.self)
    {
      $1.add($0.names.orientations, $0.orientations)
      $1.add($0.names.orientationsh, $0.orientationsh)
    }
  }

  func testUsdVolParticleFieldScaleAttributeAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldScaleAttributeAPI.self)
    {
      $1.add($0.names.scales, $0.scales)
      $1.add($0.names.scalesh, $0.scalesh)
    }
  }

  func testUsdVolParticleFieldOpacityAttributeAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldOpacityAttributeAPI.self)
    {
      $1.add($0.names.opacities, $0.opacities)
      $1.add($0.names.opacitiesh, $0.opacitiesh)
    }
  }

  func testUsdVolParticleFieldKernelBaseAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldKernelBaseAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdVolParticleFieldKernelGaussianEllipsoidAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldKernelGaussianEllipsoidAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdVolParticleFieldKernelGaussianSurfletAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldKernelGaussianSurfletAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdVolParticleFieldKernelConstantSurfletAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldKernelConstantSurfletAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdVolParticleFieldRadianceBaseAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldRadianceBaseAPI.self)
    {
      _ = ($0, $1)
    }
  }

  func testUsdVolParticleFieldSphericalHarmonicsAttributeAPI()
  {
    SchemaCheck.run(UsdVol.ParticleFieldSphericalHarmonicsAttributeAPI.self)
    {
      $1.add($0.names.radiance.sphericalHarmonicsDegree, $0.radiance.sphericalHarmonicsDegree)
      $1.add($0.names.radiance.sphericalHarmonicsCoefficients, $0.radiance.sphericalHarmonicsCoefficients)
      $1.add($0.names.radiance.sphericalHarmonicsCoefficientsh, $0.radiance.sphericalHarmonicsCoefficientsh)
    }
  }

  func testUsdVolParticleField3DGaussianSplat()
  {
    SchemaCheck.run(UsdVol.ParticleField3DGaussianSplat.self)
    {
      $1.add($0.names.projectionModeHint, $0.projectionModeHint)
      $1.add($0.names.sortingModeHint, $0.sortingModeHint)
      $1.add($0.names.primvars.displayColor, $0.primvars.displayColor)
      $1.add($0.names.primvars.displayOpacity, $0.primvars.displayOpacity)
      $1.add($0.names.doubleSided, $0.doubleSided)
      $1.add($0.names.orientation, $0.orientation)
      $1.add($0.names.extent, $0.extent)
      $1.add($0.names.xformOpOrder, $0.xformOpOrder)
      $1.add($0.names.visibility, $0.visibility)
      $1.add($0.names.purpose, $0.purpose)
      $1.add($0.names.proxyPrim, $0.proxyPrim)
      $1.add($0.names.positions, $0.positions)
      $1.add($0.names.positionsh, $0.positionsh)
      $1.add($0.names.orientations, $0.orientations)
      $1.add($0.names.orientationsh, $0.orientationsh)
      $1.add($0.names.scales, $0.scales)
      $1.add($0.names.scalesh, $0.scalesh)
      $1.add($0.names.opacities, $0.opacities)
      $1.add($0.names.opacitiesh, $0.opacitiesh)
      $1.add($0.names.radiance.sphericalHarmonicsDegree, $0.radiance.sphericalHarmonicsDegree)
      $1.add($0.names.radiance.sphericalHarmonicsCoefficients, $0.radiance.sphericalHarmonicsCoefficients)
      $1.add($0.names.radiance.sphericalHarmonicsCoefficientsh, $0.radiance.sphericalHarmonicsCoefficientsh)
    }
  }
}
