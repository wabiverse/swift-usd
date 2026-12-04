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

#if canImport(UsdPhysics)
  import UsdPhysics
  import Tf
#else
  import OpenUSD
#endif

/// the tokens are built once, and shared.
private struct StaticData: @unchecked Sendable
{
  static let shared = StaticData()

  let tokens = Pixar.UsdPhysicsTokensType()
}

public extension UsdPhysics
{
  /// The words the UsdPhysics library uses, the names of properties are on the schemas, like `UsdPhysics.Scene.names.physics.gravityDirection`.
  enum Tokens: CaseIterable
  {
    case acceleration
    case angular
    case boundingCube
    case boundingSphere
    case colliders
    case convexDecomposition
    case convexHull
    case distance
    case drive
    case force
    case kilogramsPerUnit
    case limit
    case linear
    case meshSimplification
    case `none`
    case rotX
    case rotY
    case rotZ
    case transX
    case transY
    case transZ
    case x
    case y
    case z
    case physicsArticulationRootAPI
    case physicsCollisionAPI
    case physicsCollisionGroup
    case physicsDistanceJoint
    case physicsDriveAPI
    case physicsFilteredPairsAPI
    case physicsFixedJoint
    case physicsJoint
    case physicsLimitAPI
    case physicsMassAPI
    case physicsMaterialAPI
    case physicsMeshCollisionAPI
    case physicsPrismaticJoint
    case physicsRevoluteJoint
    case physicsRigidBodyAPI
    case physicsScene
    case physicsSphericalJoint

    public var token: Tf.Token
    {
      switch self
      {
        case .acceleration: StaticData.shared.tokens.acceleration
        case .angular: StaticData.shared.tokens.angular
        case .boundingCube: StaticData.shared.tokens.boundingCube
        case .boundingSphere: StaticData.shared.tokens.boundingSphere
        case .colliders: StaticData.shared.tokens.colliders
        case .convexDecomposition: StaticData.shared.tokens.convexDecomposition
        case .convexHull: StaticData.shared.tokens.convexHull
        case .distance: StaticData.shared.tokens.distance
        case .drive: StaticData.shared.tokens.drive
        case .force: StaticData.shared.tokens.force
        case .kilogramsPerUnit: StaticData.shared.tokens.kilogramsPerUnit
        case .limit: StaticData.shared.tokens.limit
        case .linear: StaticData.shared.tokens.linear
        case .meshSimplification: StaticData.shared.tokens.meshSimplification
        case .none: StaticData.shared.tokens.`none`
        case .rotX: StaticData.shared.tokens.rotX
        case .rotY: StaticData.shared.tokens.rotY
        case .rotZ: StaticData.shared.tokens.rotZ
        case .transX: StaticData.shared.tokens.transX
        case .transY: StaticData.shared.tokens.transY
        case .transZ: StaticData.shared.tokens.transZ
        case .x: StaticData.shared.tokens.x
        case .y: StaticData.shared.tokens.y
        case .z: StaticData.shared.tokens.z
        case .physicsArticulationRootAPI: StaticData.shared.tokens.PhysicsArticulationRootAPI
        case .physicsCollisionAPI: StaticData.shared.tokens.PhysicsCollisionAPI
        case .physicsCollisionGroup: StaticData.shared.tokens.PhysicsCollisionGroup
        case .physicsDistanceJoint: StaticData.shared.tokens.PhysicsDistanceJoint
        case .physicsDriveAPI: StaticData.shared.tokens.PhysicsDriveAPI
        case .physicsFilteredPairsAPI: StaticData.shared.tokens.PhysicsFilteredPairsAPI
        case .physicsFixedJoint: StaticData.shared.tokens.PhysicsFixedJoint
        case .physicsJoint: StaticData.shared.tokens.PhysicsJoint
        case .physicsLimitAPI: StaticData.shared.tokens.PhysicsLimitAPI
        case .physicsMassAPI: StaticData.shared.tokens.PhysicsMassAPI
        case .physicsMaterialAPI: StaticData.shared.tokens.PhysicsMaterialAPI
        case .physicsMeshCollisionAPI: StaticData.shared.tokens.PhysicsMeshCollisionAPI
        case .physicsPrismaticJoint: StaticData.shared.tokens.PhysicsPrismaticJoint
        case .physicsRevoluteJoint: StaticData.shared.tokens.PhysicsRevoluteJoint
        case .physicsRigidBodyAPI: StaticData.shared.tokens.PhysicsRigidBodyAPI
        case .physicsScene: StaticData.shared.tokens.PhysicsScene
        case .physicsSphericalJoint: StaticData.shared.tokens.PhysicsSphericalJoint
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
  nonisolated(unsafe) static let acceleration = UsdPhysics.Tokens.acceleration.token
  nonisolated(unsafe) static let boundingCube = UsdPhysics.Tokens.boundingCube.token
  nonisolated(unsafe) static let boundingSphere = UsdPhysics.Tokens.boundingSphere.token
  nonisolated(unsafe) static let colliders = UsdPhysics.Tokens.colliders.token
  nonisolated(unsafe) static let convexDecomposition = UsdPhysics.Tokens.convexDecomposition.token
  nonisolated(unsafe) static let convexHull = UsdPhysics.Tokens.convexHull.token
  nonisolated(unsafe) static let distance = UsdPhysics.Tokens.distance.token
  nonisolated(unsafe) static let drive = UsdPhysics.Tokens.drive.token
  nonisolated(unsafe) static let force = UsdPhysics.Tokens.force.token
  nonisolated(unsafe) static let kilogramsPerUnit = UsdPhysics.Tokens.kilogramsPerUnit.token
  nonisolated(unsafe) static let limit = UsdPhysics.Tokens.limit.token
  nonisolated(unsafe) static let meshSimplification = UsdPhysics.Tokens.meshSimplification.token
  nonisolated(unsafe) static let `none` = UsdPhysics.Tokens.none.token
  nonisolated(unsafe) static let rotX = UsdPhysics.Tokens.rotX.token
  nonisolated(unsafe) static let rotY = UsdPhysics.Tokens.rotY.token
  nonisolated(unsafe) static let rotZ = UsdPhysics.Tokens.rotZ.token
  nonisolated(unsafe) static let transX = UsdPhysics.Tokens.transX.token
  nonisolated(unsafe) static let transY = UsdPhysics.Tokens.transY.token
  nonisolated(unsafe) static let transZ = UsdPhysics.Tokens.transZ.token
  nonisolated(unsafe) static let physicsArticulationRootAPI = UsdPhysics.Tokens.physicsArticulationRootAPI.token
  nonisolated(unsafe) static let physicsCollisionAPI = UsdPhysics.Tokens.physicsCollisionAPI.token
  nonisolated(unsafe) static let physicsCollisionGroup = UsdPhysics.Tokens.physicsCollisionGroup.token
  nonisolated(unsafe) static let physicsDistanceJoint = UsdPhysics.Tokens.physicsDistanceJoint.token
  nonisolated(unsafe) static let physicsDriveAPI = UsdPhysics.Tokens.physicsDriveAPI.token
  nonisolated(unsafe) static let physicsFilteredPairsAPI = UsdPhysics.Tokens.physicsFilteredPairsAPI.token
  nonisolated(unsafe) static let physicsFixedJoint = UsdPhysics.Tokens.physicsFixedJoint.token
  nonisolated(unsafe) static let physicsJoint = UsdPhysics.Tokens.physicsJoint.token
  nonisolated(unsafe) static let physicsLimitAPI = UsdPhysics.Tokens.physicsLimitAPI.token
  nonisolated(unsafe) static let physicsMassAPI = UsdPhysics.Tokens.physicsMassAPI.token
  nonisolated(unsafe) static let physicsMaterialAPI = UsdPhysics.Tokens.physicsMaterialAPI.token
  nonisolated(unsafe) static let physicsMeshCollisionAPI = UsdPhysics.Tokens.physicsMeshCollisionAPI.token
  nonisolated(unsafe) static let physicsPrismaticJoint = UsdPhysics.Tokens.physicsPrismaticJoint.token
  nonisolated(unsafe) static let physicsRevoluteJoint = UsdPhysics.Tokens.physicsRevoluteJoint.token
  nonisolated(unsafe) static let physicsRigidBodyAPI = UsdPhysics.Tokens.physicsRigidBodyAPI.token
  nonisolated(unsafe) static let physicsScene = UsdPhysics.Tokens.physicsScene.token
  nonisolated(unsafe) static let physicsSphericalJoint = UsdPhysics.Tokens.physicsSphericalJoint.token
}
