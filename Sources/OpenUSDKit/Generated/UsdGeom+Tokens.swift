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

#if canImport(UsdGeom)
  import UsdGeom
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdGeomTokensType()
}

public extension UsdGeom
{
  /// The words the UsdGeom library uses, the names of properties are on the schemas, like `UsdGeom.Gprim.names.primvars.displayColor`.
  enum Tokens: CaseIterable
  {
    case accelerations
    case all
    case angularVelocities
    case axis
    case backPlate
    case basis
    case bezier
    case bilinear
    case boundaries
    case bounds
    case box
    case bspline
    case cards
    case catmullClark
    case catmullRom
    case clippingPlanes
    case clippingRange
    case closed
    case constant
    case cornerIndices
    case cornerSharpnesses
    case cornersOnly
    case cornersPlus1
    case cornersPlus2
    case creaseIndices
    case creaseLengths
    case creaseSharpnesses
    case cross
    case cubic
    case curveVertexCounts
    case default_
    case doubleSided
    case edge
    case edgeAndCorner
    case edgeOnly
    case elementSize
    case elementType
    case exposure
    case extent
    case extentsHint
    case face
    case faceVarying
    case faceVaryingLinearInterpolation
    case faceVertexCounts
    case faceVertexIndices
    case familyName
    case focalLength
    case focusDistance
    case fromTexture
    case fStop
    case full
    case guide
    case guideVisibility
    case height
    case hermite
    case holeIndices
    case horizontalAperture
    case horizontalApertureOffset
    case ids
    case inactiveIds
    case indices
    case inherited
    case interpolateBoundary
    case interpolation
    case invisible
    case invisibleIds
    case knots
    case left
    case leftHanded
    case length
    case linear
    case loop
    case metersPerUnit
    case mono
    case mute
    case none_
    case nonOverlapping
    case nonperiodic
    case normals
    case open
    case order
    case orientation
    case orientations
    case orientationsf
    case origin
    case orthographic
    case partition
    case periodic
    case perspective
    case pinned
    case pivot
    case point
    case pointsAttr
    case pointWeights
    case positions
    case power
    case projection
    case protoIndices
    case prototypes
    case proxy
    case proxyPrim
    case proxyVisibility
    case purpose
    case radius
    case radiusBottom
    case radiusTop
    case ranges
    case render
    case renderVisibility
    case right
    case rightHanded
    case scales
    case segment
    case simple
    case size
    case smooth
    case solo
    case stereoRole
    case subdivisionScheme
    case surfaceFaceVertexIndices
    case tangents
    case tetrahedron
    case tetVertexIndices
    case triangleSubdivisionRule
    case type
    case uForm
    case uKnots
    case unauthoredValuesIndex
    case uniform
    case unrestricted
    case uOrder
    case upAxis
    case uRange
    case uVertexCount
    case varying
    case velocities
    case vertex
    case verticalAperture
    case verticalApertureOffset
    case vForm
    case visibility
    case visible
    case vKnots
    case vOrder
    case vRange
    case vVertexCount
    case width
    case widths
    case wrap
    case x
    case xformOpOrder
    case y
    case z
    case backPlateAPI
    case basisCurves
    case boundable
    case camera
    case capsule
    case capsule_1
    case cone
    case cube
    case curves
    case cylinder
    case cylinder_1
    case geomModelAPI
    case geomSubset
    case gprim
    case hermiteCurves
    case imageable
    case mesh
    case motionAPI
    case nurbsCurves
    case nurbsPatch
    case plane
    case pointBased
    case pointInstancer
    case points
    case primvarsAPI
    case scope
    case sphere
    case tetMesh
    case visibilityAPI
    case xform
    case xformable
    case xformCommonAPI

    public var token: Tf.Token
    {
      switch self
      {
        case .accelerations: StaticData.shared.tokens.accelerations
        case .all: StaticData.shared.tokens.all
        case .angularVelocities: StaticData.shared.tokens.angularVelocities
        case .axis: StaticData.shared.tokens.axis
        case .backPlate: StaticData.shared.tokens.backPlate
        case .basis: StaticData.shared.tokens.basis
        case .bezier: StaticData.shared.tokens.bezier
        case .bilinear: StaticData.shared.tokens.bilinear
        case .boundaries: StaticData.shared.tokens.boundaries
        case .bounds: StaticData.shared.tokens.bounds
        case .box: StaticData.shared.tokens.box
        case .bspline: StaticData.shared.tokens.bspline
        case .cards: StaticData.shared.tokens.cards
        case .catmullClark: StaticData.shared.tokens.catmullClark
        case .catmullRom: StaticData.shared.tokens.catmullRom
        case .clippingPlanes: StaticData.shared.tokens.clippingPlanes
        case .clippingRange: StaticData.shared.tokens.clippingRange
        case .closed: StaticData.shared.tokens.closed
        case .constant: StaticData.shared.tokens.constant
        case .cornerIndices: StaticData.shared.tokens.cornerIndices
        case .cornerSharpnesses: StaticData.shared.tokens.cornerSharpnesses
        case .cornersOnly: StaticData.shared.tokens.cornersOnly
        case .cornersPlus1: StaticData.shared.tokens.cornersPlus1
        case .cornersPlus2: StaticData.shared.tokens.cornersPlus2
        case .creaseIndices: StaticData.shared.tokens.creaseIndices
        case .creaseLengths: StaticData.shared.tokens.creaseLengths
        case .creaseSharpnesses: StaticData.shared.tokens.creaseSharpnesses
        case .cross: StaticData.shared.tokens.cross
        case .cubic: StaticData.shared.tokens.cubic
        case .curveVertexCounts: StaticData.shared.tokens.curveVertexCounts
        case .default_: StaticData.shared.tokens.default_
        case .doubleSided: StaticData.shared.tokens.doubleSided
        case .edge: StaticData.shared.tokens.edge
        case .edgeAndCorner: StaticData.shared.tokens.edgeAndCorner
        case .edgeOnly: StaticData.shared.tokens.edgeOnly
        case .elementSize: StaticData.shared.tokens.elementSize
        case .elementType: StaticData.shared.tokens.elementType
        case .exposure: StaticData.shared.tokens.exposure
        case .extent: StaticData.shared.tokens.extent
        case .extentsHint: StaticData.shared.tokens.extentsHint
        case .face: StaticData.shared.tokens.face
        case .faceVarying: StaticData.shared.tokens.faceVarying
        case .faceVaryingLinearInterpolation: StaticData.shared.tokens.faceVaryingLinearInterpolation
        case .faceVertexCounts: StaticData.shared.tokens.faceVertexCounts
        case .faceVertexIndices: StaticData.shared.tokens.faceVertexIndices
        case .familyName: StaticData.shared.tokens.familyName
        case .focalLength: StaticData.shared.tokens.focalLength
        case .focusDistance: StaticData.shared.tokens.focusDistance
        case .fromTexture: StaticData.shared.tokens.fromTexture
        case .fStop: StaticData.shared.tokens.fStop
        case .full: StaticData.shared.tokens.full
        case .guide: StaticData.shared.tokens.guide
        case .guideVisibility: StaticData.shared.tokens.guideVisibility
        case .height: StaticData.shared.tokens.height
        case .hermite: StaticData.shared.tokens.hermite
        case .holeIndices: StaticData.shared.tokens.holeIndices
        case .horizontalAperture: StaticData.shared.tokens.horizontalAperture
        case .horizontalApertureOffset: StaticData.shared.tokens.horizontalApertureOffset
        case .ids: StaticData.shared.tokens.ids
        case .inactiveIds: StaticData.shared.tokens.inactiveIds
        case .indices: StaticData.shared.tokens.indices
        case .inherited: StaticData.shared.tokens.inherited
        case .interpolateBoundary: StaticData.shared.tokens.interpolateBoundary
        case .interpolation: StaticData.shared.tokens.interpolation
        case .invisible: StaticData.shared.tokens.invisible
        case .invisibleIds: StaticData.shared.tokens.invisibleIds
        case .knots: StaticData.shared.tokens.knots
        case .left: StaticData.shared.tokens.left
        case .leftHanded: StaticData.shared.tokens.leftHanded
        case .length: StaticData.shared.tokens.length
        case .linear: StaticData.shared.tokens.linear
        case .loop: StaticData.shared.tokens.loop
        case .metersPerUnit: StaticData.shared.tokens.metersPerUnit
        case .mono: StaticData.shared.tokens.mono
        case .mute: StaticData.shared.tokens.mute
        case .none_: StaticData.shared.tokens.`none`
        case .nonOverlapping: StaticData.shared.tokens.nonOverlapping
        case .nonperiodic: StaticData.shared.tokens.nonperiodic
        case .normals: StaticData.shared.tokens.normals
        case .open: StaticData.shared.tokens.open
        case .order: StaticData.shared.tokens.order
        case .orientation: StaticData.shared.tokens.orientation
        case .orientations: StaticData.shared.tokens.orientations
        case .orientationsf: StaticData.shared.tokens.orientationsf
        case .origin: StaticData.shared.tokens.origin
        case .orthographic: StaticData.shared.tokens.orthographic
        case .partition: StaticData.shared.tokens.partition
        case .periodic: StaticData.shared.tokens.periodic
        case .perspective: StaticData.shared.tokens.perspective
        case .pinned: StaticData.shared.tokens.pinned
        case .pivot: StaticData.shared.tokens.pivot
        case .point: StaticData.shared.tokens.point
        case .pointsAttr: StaticData.shared.tokens.points
        case .pointWeights: StaticData.shared.tokens.pointWeights
        case .positions: StaticData.shared.tokens.positions
        case .power: StaticData.shared.tokens.power
        case .projection: StaticData.shared.tokens.projection
        case .protoIndices: StaticData.shared.tokens.protoIndices
        case .prototypes: StaticData.shared.tokens.prototypes
        case .proxy: StaticData.shared.tokens.proxy
        case .proxyPrim: StaticData.shared.tokens.proxyPrim
        case .proxyVisibility: StaticData.shared.tokens.proxyVisibility
        case .purpose: StaticData.shared.tokens.purpose
        case .radius: StaticData.shared.tokens.radius
        case .radiusBottom: StaticData.shared.tokens.radiusBottom
        case .radiusTop: StaticData.shared.tokens.radiusTop
        case .ranges: StaticData.shared.tokens.ranges
        case .render: StaticData.shared.tokens.render
        case .renderVisibility: StaticData.shared.tokens.renderVisibility
        case .right: StaticData.shared.tokens.right
        case .rightHanded: StaticData.shared.tokens.rightHanded
        case .scales: StaticData.shared.tokens.scales
        case .segment: StaticData.shared.tokens.segment
        case .simple: StaticData.shared.tokens.simple
        case .size: StaticData.shared.tokens.size
        case .smooth: StaticData.shared.tokens.smooth
        case .solo: StaticData.shared.tokens.solo
        case .stereoRole: StaticData.shared.tokens.stereoRole
        case .subdivisionScheme: StaticData.shared.tokens.subdivisionScheme
        case .surfaceFaceVertexIndices: StaticData.shared.tokens.surfaceFaceVertexIndices
        case .tangents: StaticData.shared.tokens.tangents
        case .tetrahedron: StaticData.shared.tokens.tetrahedron
        case .tetVertexIndices: StaticData.shared.tokens.tetVertexIndices
        case .triangleSubdivisionRule: StaticData.shared.tokens.triangleSubdivisionRule
        case .type: StaticData.shared.tokens.type
        case .uForm: StaticData.shared.tokens.uForm
        case .uKnots: StaticData.shared.tokens.uKnots
        case .unauthoredValuesIndex: StaticData.shared.tokens.unauthoredValuesIndex
        case .uniform: StaticData.shared.tokens.uniform
        case .unrestricted: StaticData.shared.tokens.unrestricted
        case .uOrder: StaticData.shared.tokens.uOrder
        case .upAxis: StaticData.shared.tokens.upAxis
        case .uRange: StaticData.shared.tokens.uRange
        case .uVertexCount: StaticData.shared.tokens.uVertexCount
        case .varying: StaticData.shared.tokens.varying
        case .velocities: StaticData.shared.tokens.velocities
        case .vertex: StaticData.shared.tokens.vertex
        case .verticalAperture: StaticData.shared.tokens.verticalAperture
        case .verticalApertureOffset: StaticData.shared.tokens.verticalApertureOffset
        case .vForm: StaticData.shared.tokens.vForm
        case .visibility: StaticData.shared.tokens.visibility
        case .visible: StaticData.shared.tokens.visible
        case .vKnots: StaticData.shared.tokens.vKnots
        case .vOrder: StaticData.shared.tokens.vOrder
        case .vRange: StaticData.shared.tokens.vRange
        case .vVertexCount: StaticData.shared.tokens.vVertexCount
        case .width: StaticData.shared.tokens.width
        case .widths: StaticData.shared.tokens.widths
        case .wrap: StaticData.shared.tokens.wrap
        case .x: StaticData.shared.tokens.x
        case .xformOpOrder: StaticData.shared.tokens.xformOpOrder
        case .y: StaticData.shared.tokens.y
        case .z: StaticData.shared.tokens.z
        case .backPlateAPI: StaticData.shared.tokens.BackPlateAPI
        case .basisCurves: StaticData.shared.tokens.BasisCurves
        case .boundable: StaticData.shared.tokens.Boundable
        case .camera: StaticData.shared.tokens.Camera
        case .capsule: StaticData.shared.tokens.Capsule
        case .capsule_1: StaticData.shared.tokens.Capsule_1
        case .cone: StaticData.shared.tokens.Cone
        case .cube: StaticData.shared.tokens.Cube
        case .curves: StaticData.shared.tokens.Curves
        case .cylinder: StaticData.shared.tokens.Cylinder
        case .cylinder_1: StaticData.shared.tokens.Cylinder_1
        case .geomModelAPI: StaticData.shared.tokens.GeomModelAPI
        case .geomSubset: StaticData.shared.tokens.GeomSubset
        case .gprim: StaticData.shared.tokens.Gprim
        case .hermiteCurves: StaticData.shared.tokens.HermiteCurves
        case .imageable: StaticData.shared.tokens.Imageable
        case .mesh: StaticData.shared.tokens.Mesh
        case .motionAPI: StaticData.shared.tokens.MotionAPI
        case .nurbsCurves: StaticData.shared.tokens.NurbsCurves
        case .nurbsPatch: StaticData.shared.tokens.NurbsPatch
        case .plane: StaticData.shared.tokens.Plane
        case .pointBased: StaticData.shared.tokens.PointBased
        case .pointInstancer: StaticData.shared.tokens.PointInstancer
        case .points: StaticData.shared.tokens.Points
        case .primvarsAPI: StaticData.shared.tokens.PrimvarsAPI
        case .scope: StaticData.shared.tokens.Scope
        case .sphere: StaticData.shared.tokens.Sphere
        case .tetMesh: StaticData.shared.tokens.TetMesh
        case .visibilityAPI: StaticData.shared.tokens.VisibilityAPI
        case .xform: StaticData.shared.tokens.Xform
        case .xformable: StaticData.shared.tokens.Xformable
        case .xformCommonAPI: StaticData.shared.tokens.XformCommonAPI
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
  nonisolated(unsafe) static let accelerations = UsdGeom.Tokens.accelerations.token
  nonisolated(unsafe) static let all = UsdGeom.Tokens.all.token
  nonisolated(unsafe) static let angularVelocities = UsdGeom.Tokens.angularVelocities.token
  nonisolated(unsafe) static let axis = UsdGeom.Tokens.axis.token
  nonisolated(unsafe) static let backPlate = UsdGeom.Tokens.backPlate.token
  nonisolated(unsafe) static let basis = UsdGeom.Tokens.basis.token
  nonisolated(unsafe) static let bezier = UsdGeom.Tokens.bezier.token
  nonisolated(unsafe) static let bilinear = UsdGeom.Tokens.bilinear.token
  nonisolated(unsafe) static let boundaries = UsdGeom.Tokens.boundaries.token
  nonisolated(unsafe) static let bounds = UsdGeom.Tokens.bounds.token
  nonisolated(unsafe) static let box = UsdGeom.Tokens.box.token
  nonisolated(unsafe) static let bspline = UsdGeom.Tokens.bspline.token
  nonisolated(unsafe) static let cards = UsdGeom.Tokens.cards.token
  nonisolated(unsafe) static let catmullClark = UsdGeom.Tokens.catmullClark.token
  nonisolated(unsafe) static let catmullRom = UsdGeom.Tokens.catmullRom.token
  nonisolated(unsafe) static let clippingPlanes = UsdGeom.Tokens.clippingPlanes.token
  nonisolated(unsafe) static let clippingRange = UsdGeom.Tokens.clippingRange.token
  nonisolated(unsafe) static let closed = UsdGeom.Tokens.closed.token
  nonisolated(unsafe) static let constant = UsdGeom.Tokens.constant.token
  nonisolated(unsafe) static let cornerIndices = UsdGeom.Tokens.cornerIndices.token
  nonisolated(unsafe) static let cornerSharpnesses = UsdGeom.Tokens.cornerSharpnesses.token
  nonisolated(unsafe) static let cornersOnly = UsdGeom.Tokens.cornersOnly.token
  nonisolated(unsafe) static let cornersPlus1 = UsdGeom.Tokens.cornersPlus1.token
  nonisolated(unsafe) static let cornersPlus2 = UsdGeom.Tokens.cornersPlus2.token
  nonisolated(unsafe) static let creaseIndices = UsdGeom.Tokens.creaseIndices.token
  nonisolated(unsafe) static let creaseLengths = UsdGeom.Tokens.creaseLengths.token
  nonisolated(unsafe) static let creaseSharpnesses = UsdGeom.Tokens.creaseSharpnesses.token
  nonisolated(unsafe) static let cross = UsdGeom.Tokens.cross.token
  nonisolated(unsafe) static let cubic = UsdGeom.Tokens.cubic.token
  nonisolated(unsafe) static let curveVertexCounts = UsdGeom.Tokens.curveVertexCounts.token
  nonisolated(unsafe) static let default_ = UsdGeom.Tokens.default_.token
  nonisolated(unsafe) static let doubleSided = UsdGeom.Tokens.doubleSided.token
  nonisolated(unsafe) static let edge = UsdGeom.Tokens.edge.token
  nonisolated(unsafe) static let edgeAndCorner = UsdGeom.Tokens.edgeAndCorner.token
  nonisolated(unsafe) static let edgeOnly = UsdGeom.Tokens.edgeOnly.token
  nonisolated(unsafe) static let elementSize = UsdGeom.Tokens.elementSize.token
  nonisolated(unsafe) static let elementType = UsdGeom.Tokens.elementType.token
  nonisolated(unsafe) static let exposure = UsdGeom.Tokens.exposure.token
  nonisolated(unsafe) static let extent = UsdGeom.Tokens.extent.token
  nonisolated(unsafe) static let extentsHint = UsdGeom.Tokens.extentsHint.token
  nonisolated(unsafe) static let face = UsdGeom.Tokens.face.token
  nonisolated(unsafe) static let faceVarying = UsdGeom.Tokens.faceVarying.token
  nonisolated(unsafe) static let faceVaryingLinearInterpolation = UsdGeom.Tokens.faceVaryingLinearInterpolation.token
  nonisolated(unsafe) static let faceVertexCounts = UsdGeom.Tokens.faceVertexCounts.token
  nonisolated(unsafe) static let faceVertexIndices = UsdGeom.Tokens.faceVertexIndices.token
  nonisolated(unsafe) static let familyName = UsdGeom.Tokens.familyName.token
  nonisolated(unsafe) static let focalLength = UsdGeom.Tokens.focalLength.token
  nonisolated(unsafe) static let focusDistance = UsdGeom.Tokens.focusDistance.token
  nonisolated(unsafe) static let fromTexture = UsdGeom.Tokens.fromTexture.token
  nonisolated(unsafe) static let fStop = UsdGeom.Tokens.fStop.token
  nonisolated(unsafe) static let full = UsdGeom.Tokens.full.token
  nonisolated(unsafe) static let guide = UsdGeom.Tokens.guide.token
  nonisolated(unsafe) static let guideVisibility = UsdGeom.Tokens.guideVisibility.token
  nonisolated(unsafe) static let height = UsdGeom.Tokens.height.token
  nonisolated(unsafe) static let hermite = UsdGeom.Tokens.hermite.token
  nonisolated(unsafe) static let holeIndices = UsdGeom.Tokens.holeIndices.token
  nonisolated(unsafe) static let horizontalAperture = UsdGeom.Tokens.horizontalAperture.token
  nonisolated(unsafe) static let horizontalApertureOffset = UsdGeom.Tokens.horizontalApertureOffset.token
  nonisolated(unsafe) static let ids = UsdGeom.Tokens.ids.token
  nonisolated(unsafe) static let inactiveIds = UsdGeom.Tokens.inactiveIds.token
  nonisolated(unsafe) static let indices = UsdGeom.Tokens.indices.token
  nonisolated(unsafe) static let inherited = UsdGeom.Tokens.inherited.token
  nonisolated(unsafe) static let interpolateBoundary = UsdGeom.Tokens.interpolateBoundary.token
  nonisolated(unsafe) static let interpolation = UsdGeom.Tokens.interpolation.token
  nonisolated(unsafe) static let invisible = UsdGeom.Tokens.invisible.token
  nonisolated(unsafe) static let invisibleIds = UsdGeom.Tokens.invisibleIds.token
  nonisolated(unsafe) static let knots = UsdGeom.Tokens.knots.token
  nonisolated(unsafe) static let left = UsdGeom.Tokens.left.token
  nonisolated(unsafe) static let leftHanded = UsdGeom.Tokens.leftHanded.token
  nonisolated(unsafe) static let length = UsdGeom.Tokens.length.token
  nonisolated(unsafe) static let linear = UsdGeom.Tokens.linear.token
  nonisolated(unsafe) static let loop = UsdGeom.Tokens.loop.token
  nonisolated(unsafe) static let metersPerUnit = UsdGeom.Tokens.metersPerUnit.token
  nonisolated(unsafe) static let mono = UsdGeom.Tokens.mono.token
  nonisolated(unsafe) static let mute = UsdGeom.Tokens.mute.token
  nonisolated(unsafe) static let none_ = UsdGeom.Tokens.none_.token
  nonisolated(unsafe) static let nonOverlapping = UsdGeom.Tokens.nonOverlapping.token
  nonisolated(unsafe) static let nonperiodic = UsdGeom.Tokens.nonperiodic.token
  nonisolated(unsafe) static let normals = UsdGeom.Tokens.normals.token
  nonisolated(unsafe) static let open = UsdGeom.Tokens.open.token
  nonisolated(unsafe) static let order = UsdGeom.Tokens.order.token
  nonisolated(unsafe) static let orientation = UsdGeom.Tokens.orientation.token
  nonisolated(unsafe) static let orientations = UsdGeom.Tokens.orientations.token
  nonisolated(unsafe) static let orientationsf = UsdGeom.Tokens.orientationsf.token
  nonisolated(unsafe) static let origin = UsdGeom.Tokens.origin.token
  nonisolated(unsafe) static let orthographic = UsdGeom.Tokens.orthographic.token
  nonisolated(unsafe) static let partition = UsdGeom.Tokens.partition.token
  nonisolated(unsafe) static let periodic = UsdGeom.Tokens.periodic.token
  nonisolated(unsafe) static let perspective = UsdGeom.Tokens.perspective.token
  nonisolated(unsafe) static let pinned = UsdGeom.Tokens.pinned.token
  nonisolated(unsafe) static let pivot = UsdGeom.Tokens.pivot.token
  nonisolated(unsafe) static let point = UsdGeom.Tokens.point.token
  nonisolated(unsafe) static let pointsAttr = UsdGeom.Tokens.pointsAttr.token
  nonisolated(unsafe) static let pointWeights = UsdGeom.Tokens.pointWeights.token
  nonisolated(unsafe) static let positions = UsdGeom.Tokens.positions.token
  nonisolated(unsafe) static let power = UsdGeom.Tokens.power.token
  nonisolated(unsafe) static let projection = UsdGeom.Tokens.projection.token
  nonisolated(unsafe) static let protoIndices = UsdGeom.Tokens.protoIndices.token
  nonisolated(unsafe) static let prototypes = UsdGeom.Tokens.prototypes.token
  nonisolated(unsafe) static let proxy = UsdGeom.Tokens.proxy.token
  nonisolated(unsafe) static let proxyPrim = UsdGeom.Tokens.proxyPrim.token
  nonisolated(unsafe) static let proxyVisibility = UsdGeom.Tokens.proxyVisibility.token
  nonisolated(unsafe) static let purpose = UsdGeom.Tokens.purpose.token
  nonisolated(unsafe) static let radius = UsdGeom.Tokens.radius.token
  nonisolated(unsafe) static let radiusBottom = UsdGeom.Tokens.radiusBottom.token
  nonisolated(unsafe) static let radiusTop = UsdGeom.Tokens.radiusTop.token
  nonisolated(unsafe) static let ranges = UsdGeom.Tokens.ranges.token
  nonisolated(unsafe) static let render = UsdGeom.Tokens.render.token
  nonisolated(unsafe) static let renderVisibility = UsdGeom.Tokens.renderVisibility.token
  nonisolated(unsafe) static let right = UsdGeom.Tokens.right.token
  nonisolated(unsafe) static let rightHanded = UsdGeom.Tokens.rightHanded.token
  nonisolated(unsafe) static let scales = UsdGeom.Tokens.scales.token
  nonisolated(unsafe) static let segment = UsdGeom.Tokens.segment.token
  nonisolated(unsafe) static let simple = UsdGeom.Tokens.simple.token
  nonisolated(unsafe) static let size = UsdGeom.Tokens.size.token
  nonisolated(unsafe) static let smooth = UsdGeom.Tokens.smooth.token
  nonisolated(unsafe) static let solo = UsdGeom.Tokens.solo.token
  nonisolated(unsafe) static let stereoRole = UsdGeom.Tokens.stereoRole.token
  nonisolated(unsafe) static let subdivisionScheme = UsdGeom.Tokens.subdivisionScheme.token
  nonisolated(unsafe) static let surfaceFaceVertexIndices = UsdGeom.Tokens.surfaceFaceVertexIndices.token
  nonisolated(unsafe) static let tangents = UsdGeom.Tokens.tangents.token
  nonisolated(unsafe) static let tetrahedron = UsdGeom.Tokens.tetrahedron.token
  nonisolated(unsafe) static let tetVertexIndices = UsdGeom.Tokens.tetVertexIndices.token
  nonisolated(unsafe) static let triangleSubdivisionRule = UsdGeom.Tokens.triangleSubdivisionRule.token
  nonisolated(unsafe) static let type = UsdGeom.Tokens.type.token
  nonisolated(unsafe) static let uForm = UsdGeom.Tokens.uForm.token
  nonisolated(unsafe) static let uKnots = UsdGeom.Tokens.uKnots.token
  nonisolated(unsafe) static let unauthoredValuesIndex = UsdGeom.Tokens.unauthoredValuesIndex.token
  nonisolated(unsafe) static let uniform = UsdGeom.Tokens.uniform.token
  nonisolated(unsafe) static let unrestricted = UsdGeom.Tokens.unrestricted.token
  nonisolated(unsafe) static let uOrder = UsdGeom.Tokens.uOrder.token
  nonisolated(unsafe) static let upAxis = UsdGeom.Tokens.upAxis.token
  nonisolated(unsafe) static let uRange = UsdGeom.Tokens.uRange.token
  nonisolated(unsafe) static let uVertexCount = UsdGeom.Tokens.uVertexCount.token
  nonisolated(unsafe) static let varying = UsdGeom.Tokens.varying.token
  nonisolated(unsafe) static let velocities = UsdGeom.Tokens.velocities.token
  nonisolated(unsafe) static let vertex = UsdGeom.Tokens.vertex.token
  nonisolated(unsafe) static let verticalAperture = UsdGeom.Tokens.verticalAperture.token
  nonisolated(unsafe) static let verticalApertureOffset = UsdGeom.Tokens.verticalApertureOffset.token
  nonisolated(unsafe) static let vForm = UsdGeom.Tokens.vForm.token
  nonisolated(unsafe) static let visibility = UsdGeom.Tokens.visibility.token
  nonisolated(unsafe) static let visible = UsdGeom.Tokens.visible.token
  nonisolated(unsafe) static let vKnots = UsdGeom.Tokens.vKnots.token
  nonisolated(unsafe) static let vOrder = UsdGeom.Tokens.vOrder.token
  nonisolated(unsafe) static let vRange = UsdGeom.Tokens.vRange.token
  nonisolated(unsafe) static let vVertexCount = UsdGeom.Tokens.vVertexCount.token
  nonisolated(unsafe) static let width = UsdGeom.Tokens.width.token
  nonisolated(unsafe) static let widths = UsdGeom.Tokens.widths.token
  nonisolated(unsafe) static let wrap = UsdGeom.Tokens.wrap.token
  nonisolated(unsafe) static let x = UsdGeom.Tokens.x.token
  nonisolated(unsafe) static let xformOpOrder = UsdGeom.Tokens.xformOpOrder.token
  nonisolated(unsafe) static let y = UsdGeom.Tokens.y.token
  nonisolated(unsafe) static let z = UsdGeom.Tokens.z.token
  nonisolated(unsafe) static let backPlateAPI = UsdGeom.Tokens.backPlateAPI.token
  nonisolated(unsafe) static let basisCurves = UsdGeom.Tokens.basisCurves.token
  nonisolated(unsafe) static let boundable = UsdGeom.Tokens.boundable.token
  nonisolated(unsafe) static let camera = UsdGeom.Tokens.camera.token
  nonisolated(unsafe) static let capsule = UsdGeom.Tokens.capsule.token
  nonisolated(unsafe) static let capsule_1 = UsdGeom.Tokens.capsule_1.token
  nonisolated(unsafe) static let cone = UsdGeom.Tokens.cone.token
  nonisolated(unsafe) static let cube = UsdGeom.Tokens.cube.token
  nonisolated(unsafe) static let curves = UsdGeom.Tokens.curves.token
  nonisolated(unsafe) static let cylinder = UsdGeom.Tokens.cylinder.token
  nonisolated(unsafe) static let cylinder_1 = UsdGeom.Tokens.cylinder_1.token
  nonisolated(unsafe) static let geomModelAPI = UsdGeom.Tokens.geomModelAPI.token
  nonisolated(unsafe) static let geomSubset = UsdGeom.Tokens.geomSubset.token
  nonisolated(unsafe) static let gprim = UsdGeom.Tokens.gprim.token
  nonisolated(unsafe) static let hermiteCurves = UsdGeom.Tokens.hermiteCurves.token
  nonisolated(unsafe) static let imageable = UsdGeom.Tokens.imageable.token
  nonisolated(unsafe) static let mesh = UsdGeom.Tokens.mesh.token
  nonisolated(unsafe) static let motionAPI = UsdGeom.Tokens.motionAPI.token
  nonisolated(unsafe) static let nurbsCurves = UsdGeom.Tokens.nurbsCurves.token
  nonisolated(unsafe) static let nurbsPatch = UsdGeom.Tokens.nurbsPatch.token
  nonisolated(unsafe) static let plane = UsdGeom.Tokens.plane.token
  nonisolated(unsafe) static let pointBased = UsdGeom.Tokens.pointBased.token
  nonisolated(unsafe) static let pointInstancer = UsdGeom.Tokens.pointInstancer.token
  nonisolated(unsafe) static let points = UsdGeom.Tokens.points.token
  nonisolated(unsafe) static let primvarsAPI = UsdGeom.Tokens.primvarsAPI.token
  nonisolated(unsafe) static let scope = UsdGeom.Tokens.scope.token
  nonisolated(unsafe) static let sphere = UsdGeom.Tokens.sphere.token
  nonisolated(unsafe) static let tetMesh = UsdGeom.Tokens.tetMesh.token
  nonisolated(unsafe) static let visibilityAPI = UsdGeom.Tokens.visibilityAPI.token
  nonisolated(unsafe) static let xform = UsdGeom.Tokens.xform.token
  nonisolated(unsafe) static let xformable = UsdGeom.Tokens.xformable.token
  nonisolated(unsafe) static let xformCommonAPI = UsdGeom.Tokens.xformCommonAPI.token
}
