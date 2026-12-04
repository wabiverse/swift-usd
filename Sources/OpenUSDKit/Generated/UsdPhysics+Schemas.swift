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
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdPhysics
  import Vt
#else
  import OpenUSD
#endif

/* ----- PhysicsScene. ----- */

public typealias UsdPhysicsScene = Pixar.UsdPhysicsScene

public extension UsdPhysics
{
  /// General physics simulation properties, required for simulation.
  typealias Scene = UsdPhysicsScene
}

private enum UsdPhysicsSceneKeys
{
  static let physics_gravityDirection = Usd.Property<Gf.Vec3f>("physics:gravityDirection", .vector3f, Gf.Vec3f(0.0, 0.0, 0.0))
  static let physics_gravityMagnitude = Usd.Property<Float>("physics:gravityMagnitude", .float, -.infinity)
}

extension UsdPhysics.Scene: Usd.ConcreteSchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsScene")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.Scene
{
  /// Gravity direction vector in simulation world space. Will be normalized before use. A zero vector
  /// is a request to use the negative upAxis. Unitless.
  var gravityDirection: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsSceneKeys.physics_gravityDirection
  }

  /// Gravity acceleration magnitude in simulation world space. A negative value is a request to use a
  /// value equivalent to earth gravity regardless of the metersPerUnit scaling used by this scene.
  /// Units: distance/second/second.
  var gravityMagnitude: Usd.Property<Float>
  {
    UsdPhysicsSceneKeys.physics_gravityMagnitude
  }
}

/* ----- PhysicsRigidBodyAPI. ----- */

public typealias UsdPhysicsRigidBodyAPI = Pixar.UsdPhysicsRigidBodyAPI

public extension UsdPhysics
{
  /// Applies physics body attributes to any UsdGeomXformable prim and marks that prim to be driven by
  /// a simulation. If a simulation is running it will update this prim's pose. All prims in the
  /// hierarchy below this prim should move rigidly along with the body, except when the descendant
  /// prim has its own UsdPhysicsRigidBodyAPI (marking a separate rigid body subtree which moves
  /// independently of the parent rigid body).
  typealias RigidBodyAPI = UsdPhysicsRigidBodyAPI
}

private enum UsdPhysicsRigidBodyAPIKeys
{
  static let physics_rigidBodyEnabled = Usd.Property<Bool>("physics:rigidBodyEnabled", .bool, true)
  static let physics_kinematicEnabled = Usd.Property<Bool>("physics:kinematicEnabled", .bool, false)
  static let physics_simulationOwner = Usd.RelationshipKey(name: "physics:simulationOwner")
  static let physics_startsAsleep = Usd.UniformProperty<Bool>("physics:startsAsleep", .bool, false)
  static let physics_velocity = Usd.Property<Gf.Vec3f>("physics:velocity", .vector3f, Gf.Vec3f(0.0, 0.0, 0.0))
  static let physics_angularVelocity = Usd.Property<Gf.Vec3f>("physics:angularVelocity", .vector3f, Gf.Vec3f(0.0, 0.0, 0.0))
}

extension UsdPhysics.RigidBodyAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsRigidBodyAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.RigidBodyAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.RigidBodyAPI
{
  /// Determines if this PhysicsRigidBodyAPI is enabled.
  var rigidBodyEnabled: Usd.Property<Bool>
  {
    UsdPhysicsRigidBodyAPIKeys.physics_rigidBodyEnabled
  }

  /// Determines whether the body is kinematic or not. A kinematic body is a body that is moved
  /// through animated poses or through user defined poses. The simulation derives velocities for the
  /// kinematic body based on the external motion. When a continuous motion is not desired, this
  /// kinematic flag should be set to false.
  var kinematicEnabled: Usd.Property<Bool>
  {
    UsdPhysicsRigidBodyAPIKeys.physics_kinematicEnabled
  }

  /// Single PhysicsScene that will simulate this body. By default this is the first PhysicsScene
  /// found in the stage using UsdStage::Traverse().
  var simulationOwner: Usd.RelationshipKey
  {
    UsdPhysicsRigidBodyAPIKeys.physics_simulationOwner
  }

  /// Determines if the body is asleep when the simulation starts.
  var startsAsleep: Usd.UniformProperty<Bool>
  {
    UsdPhysicsRigidBodyAPIKeys.physics_startsAsleep
  }

  /// Linear velocity in the same space as the node's xform. Units: distance/second.
  var velocity: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsRigidBodyAPIKeys.physics_velocity
  }

  /// Angular velocity in the same space as the node's xform. Units: degrees/second.
  var angularVelocity: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsRigidBodyAPIKeys.physics_angularVelocity
  }
}

/* ----- PhysicsMassAPI. ----- */

public typealias UsdPhysicsMassAPI = Pixar.UsdPhysicsMassAPI

public extension UsdPhysics
{
  /// Defines explicit mass properties (mass, density, inertia etc.). MassAPI can be applied to any
  /// object that has a PhysicsCollisionAPI or a PhysicsRigidBodyAPI, and takes effect only while that
  /// collider or rigid body is enabled. A prim whose physics:collisionEnabled or
  /// physics:rigidBodyEnabled is false is not simulated, and its MassAPI is ignored.
  typealias MassAPI = UsdPhysicsMassAPI
}

private enum UsdPhysicsMassAPIKeys
{
  static let physics_mass = Usd.Property<Float>("physics:mass", .float, 0.0)
  static let physics_density = Usd.Property<Float>("physics:density", .float, 0.0)
  static let physics_centerOfMass = Usd.Property<Gf.Vec3f>("physics:centerOfMass", .point3f, Gf.Vec3f(-.infinity, -.infinity, -.infinity))
  static let physics_diagonalInertia = Usd.Property<Gf.Vec3f>("physics:diagonalInertia", .float3, Gf.Vec3f(0.0, 0.0, 0.0))
  static let physics_principalAxes = Usd.Property<Gf.Quatf>("physics:principalAxes", .quatf, Gf.Quatf(0, 0, 0, 0))
}

extension UsdPhysics.MassAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsMassAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.MassAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.MassAPI
{
  /// If non-zero, directly specifies the mass of the object. Note that any child prim can also have a
  /// mass when they apply massAPI. In this case, the precedence rule is 'parent mass overrides the
  /// child's'. This may come as counter-intuitive, but mass is a computed quantity and in general not
  /// accumulative. For example, if a parent has mass of 10, and one of two children has mass of 20,
  /// allowing child's mass to override its parent results in a mass of -10 for the other child. Note
  /// if mass is 0.0 it is ignored. Units: mass.
  var mass: Usd.Property<Float>
  {
    UsdPhysicsMassAPIKeys.physics_mass
  }

  /// If non-zero, specifies the density of the object. In the context of rigid body physics, density
  /// indirectly results in setting mass via (mass = density x volume of the object). How the volume
  /// is computed is up to implementation of the physics system. It is generally computed from the
  /// collision approximation rather than the graphical mesh. In the case where both density and mass
  /// are specified for the same object, mass has precedence over density. Unlike mass, child's prim's
  /// density overrides parent prim's density as it is accumulative. Note that density of a
  /// collisionAPI can be also alternatively set through a PhysicsMaterialAPI. The material density
  /// has the weakest precedence in density definition. Note if density is 0.0 it is ignored. Units:
  /// mass/distance/distance/distance.
  var density: Usd.Property<Float>
  {
    UsdPhysicsMassAPIKeys.physics_density
  }

  /// Center of mass in the prim's local space. Units: distance.
  var centerOfMass: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsMassAPIKeys.physics_centerOfMass
  }

  /// If non-zero, specifies diagonalized inertia tensor along the principal axes. Note if
  /// diagonalInertial is (0.0, 0.0, 0.0) it is ignored. Units: mass*distance*distance.
  var diagonalInertia: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsMassAPIKeys.physics_diagonalInertia
  }

  /// Orientation of the inertia tensor's principal axes in the prim's local space.
  var principalAxes: Usd.Property<Gf.Quatf>
  {
    UsdPhysicsMassAPIKeys.physics_principalAxes
  }
}

/* ----- PhysicsCollisionAPI. ----- */

public typealias UsdPhysicsCollisionAPI = Pixar.UsdPhysicsCollisionAPI

public extension UsdPhysics
{
  /// Applies collision attributes to a UsdGeomXformable prim. If a simulation is running, this
  /// geometry will collide with other geometries that have PhysicsCollisionAPI applied. If any prim
  /// in the parent hierarchy has the RigidBodyAPI applied, the collider is considered a part of the
  /// closest ancestor body. If there is no body in the parent hierarchy, this collider is considered
  /// to be static.
  typealias CollisionAPI = UsdPhysicsCollisionAPI
}

private enum UsdPhysicsCollisionAPIKeys
{
  static let physics_collisionEnabled = Usd.Property<Bool>("physics:collisionEnabled", .bool, true)
  static let physics_simulationOwner = Usd.RelationshipKey(name: "physics:simulationOwner")
}

extension UsdPhysics.CollisionAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsCollisionAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.CollisionAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.CollisionAPI
{
  /// Determines if the PhysicsCollisionAPI is enabled.
  var collisionEnabled: Usd.Property<Bool>
  {
    UsdPhysicsCollisionAPIKeys.physics_collisionEnabled
  }

  /// Single PhysicsScene that will simulate this collider. By default this object belongs to the
  /// first PhysicsScene. Note that if a RigidBodyAPI in the hierarchy above has a different
  /// simulationOwner then it has a precedence over this relationship.
  var simulationOwner: Usd.RelationshipKey
  {
    UsdPhysicsCollisionAPIKeys.physics_simulationOwner
  }
}

/* ----- PhysicsMeshCollisionAPI. ----- */

public typealias UsdPhysicsMeshCollisionAPI = Pixar.UsdPhysicsMeshCollisionAPI

public extension UsdPhysics
{
  /// Attributes to control how a Mesh is made into a collider. Can be applied to only a USDGeomMesh
  /// in addition to its PhysicsCollisionAPI.
  typealias MeshCollisionAPI = UsdPhysicsMeshCollisionAPI
}

public extension UsdPhysics.MeshCollisionAPI
{
  /// The values the schema allows for `physics:approximation`.
  struct Approximation: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let `none` = Self("none")
    public static let convexDecomposition = Self("convexDecomposition")
    public static let convexHull = Self("convexHull")
    public static let boundingSphere = Self("boundingSphere")
    public static let boundingCube = Self("boundingCube")
    public static let meshSimplification = Self("meshSimplification")

    public static let allCases: [Self] = [.none, .convexDecomposition, .convexHull, .boundingSphere, .boundingCube, .meshSimplification]
  }
}

private enum UsdPhysicsMeshCollisionAPIKeys
{
  static let physics_approximation = Usd.UniformProperty<UsdPhysics.MeshCollisionAPI.Approximation>("physics:approximation", .token, .none)
}

extension UsdPhysics.MeshCollisionAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsMeshCollisionAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.MeshCollisionAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.MeshCollisionAPI
{
  /// Determines the mesh's collision approximation: "none" - The mesh geometry is used directly as a
  /// collider without any approximation. "convexDecomposition" - A convex mesh decomposition is
  /// performed. This results in a set of convex mesh colliders. "convexHull" - A convex hull of the
  /// mesh is generated and used as the collider. "boundingSphere" - A bounding sphere is computed
  /// around the mesh and used as a collider. "boundingCube" - An optimally fitting box collider is
  /// computed around the mesh. "meshSimplification" - A mesh simplification step is performed,
  /// resulting in a simplified triangle mesh collider.
  var approximation: Usd.UniformProperty<UsdPhysics.MeshCollisionAPI.Approximation>
  {
    UsdPhysicsMeshCollisionAPIKeys.physics_approximation
  }
}

/* ----- PhysicsMaterialAPI. ----- */

public typealias UsdPhysicsMaterialAPI = Pixar.UsdPhysicsMaterialAPI

public extension UsdPhysics
{
  /// Adds simulation material properties to a Material. All collisions that have a relationship to
  /// this material will have their collision response defined through this material.
  typealias MaterialAPI = UsdPhysicsMaterialAPI
}

private enum UsdPhysicsMaterialAPIKeys
{
  static let physics_dynamicFriction = Usd.Property<Float>("physics:dynamicFriction", .float, 0.0)
  static let physics_staticFriction = Usd.Property<Float>("physics:staticFriction", .float, 0.0)
  static let physics_restitution = Usd.Property<Float>("physics:restitution", .float, 0.0)
  static let physics_density = Usd.Property<Float>("physics:density", .float, 0.0)
}

extension UsdPhysics.MaterialAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsMaterialAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.MaterialAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.MaterialAPI
{
  /// Dynamic friction coefficient. Unitless.
  var dynamicFriction: Usd.Property<Float>
  {
    UsdPhysicsMaterialAPIKeys.physics_dynamicFriction
  }

  /// Static friction coefficient. Unitless.
  var staticFriction: Usd.Property<Float>
  {
    UsdPhysicsMaterialAPIKeys.physics_staticFriction
  }

  /// Restitution coefficient. Unitless.
  var restitution: Usd.Property<Float>
  {
    UsdPhysicsMaterialAPIKeys.physics_restitution
  }

  /// If non-zero, defines the density of the material. This can be used for body mass computation,
  /// see PhysicsMassAPI. Note that if the density is 0.0 it is ignored. Units:
  /// mass/distance/distance/distance.
  var density: Usd.Property<Float>
  {
    UsdPhysicsMaterialAPIKeys.physics_density
  }
}

/* ----- PhysicsCollisionGroup. ----- */

public typealias UsdPhysicsCollisionGroup = Pixar.UsdPhysicsCollisionGroup

public extension UsdPhysics
{
  /// Defines a collision group for coarse filtering. When a collision occurs between two objects that
  /// have a PhysicsCollisionGroup assigned, they will collide with each other unless this
  /// PhysicsCollisionGroup pair is filtered. See filteredGroups attribute.
  typealias CollisionGroup = UsdPhysicsCollisionGroup
}

private enum UsdPhysicsCollisionGroupKeys
{
  static let physics_filteredGroups = Usd.RelationshipKey(name: "physics:filteredGroups")
  static let physics_mergeGroup = Usd.Property<String?>("physics:mergeGroup", .string, nil)
  static let physics_invertFilteredGroups = Usd.Property<Bool?>("physics:invertFilteredGroups", .bool, nil)
}

extension UsdPhysics.CollisionGroup: Usd.ConcreteSchema, Usd.Namespaces.HasCollection, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsCollisionGroup")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Collection.Keys where Holder == UsdPhysics.CollisionGroup
{
  /// The colliders collection, which is always there.
  var colliders: Usd.InstanceKey<Usd.CollectionAPI>
  {
    .init("colliders")
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.CollisionGroup
{
  /// References a list of PhysicsCollisionGroups with which collisions should be ignored.
  var filteredGroups: Usd.RelationshipKey
  {
    UsdPhysicsCollisionGroupKeys.physics_filteredGroups
  }

  /// If non-empty, any collision groups in a stage with a matching mergeGroup should be considered to
  /// refer to the same collection. Matching collision groups should behave as if there were a single
  /// group containing referenced colliders and filter groups from both collections.
  var mergeGroup: Usd.Property<String?>
  {
    UsdPhysicsCollisionGroupKeys.physics_mergeGroup
  }

  /// Normally, the filter will disable collisions against the selected filter groups. However, if
  /// this option is set, the filter will disable collisions against all colliders except for those in
  /// the selected filter groups.
  var invertFilteredGroups: Usd.Property<Bool?>
  {
    UsdPhysicsCollisionGroupKeys.physics_invertFilteredGroups
  }
}

/* ----- PhysicsFilteredPairsAPI. ----- */

public typealias UsdPhysicsFilteredPairsAPI = Pixar.UsdPhysicsFilteredPairsAPI

public extension UsdPhysics
{
  /// API to describe fine-grained filtering. If a collision between two objects occurs, this pair
  /// might be filtered if the pair is defined through this API. This API can be applied either to a
  /// body or collision or even articulation. The "filteredPairs" defines what objects it should not
  /// collide against. Note that FilteredPairsAPI filtering has precedence over CollisionGroup
  /// filtering.
  typealias FilteredPairsAPI = UsdPhysicsFilteredPairsAPI
}

private enum UsdPhysicsFilteredPairsAPIKeys
{
  static let physics_filteredPairs = Usd.RelationshipKey(name: "physics:filteredPairs")
}

extension UsdPhysics.FilteredPairsAPI: Usd.SingleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsFilteredPairsAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.FilteredPairsAPI
  {
    Apply(prim)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.FilteredPairsAPI
{
  /// Relationship to objects that should be filtered.
  var filteredPairs: Usd.RelationshipKey
  {
    UsdPhysicsFilteredPairsAPIKeys.physics_filteredPairs
  }
}

/* ----- PhysicsJoint. ----- */

public typealias UsdPhysicsJoint = Pixar.UsdPhysicsJoint

public extension UsdPhysics
{
  /// A joint constrains the movement of rigid bodies. Joint can be created between two rigid bodies
  /// or between one rigid body and world. By default joint primitive defines a D6 joint where all
  /// degrees of freedom are free. Three linear and three angular degrees of freedom. Note that
  /// default behavior is to disable collision between jointed bodies.
  typealias Joint = UsdPhysicsJoint

  /// What ``Joint`` shares with the schemas that build on it.
  protocol JointSchema: UsdGeom.ImageableSchema, Usd.Namespaces.HasPhysics
  {}
}

private enum UsdPhysicsJointKeys
{
  static let physics_body0 = Usd.RelationshipKey(name: "physics:body0")
  static let physics_body1 = Usd.RelationshipKey(name: "physics:body1")
  static let physics_localPos0 = Usd.Property<Gf.Vec3f>("physics:localPos0", .point3f, Gf.Vec3f(0.0, 0.0, 0.0))
  static let physics_localRot0 = Usd.Property<Gf.Quatf>("physics:localRot0", .quatf, Gf.Quatf(1.0, 0.0, 0.0, 0.0))
  static let physics_localPos1 = Usd.Property<Gf.Vec3f>("physics:localPos1", .point3f, Gf.Vec3f(0.0, 0.0, 0.0))
  static let physics_localRot1 = Usd.Property<Gf.Quatf>("physics:localRot1", .quatf, Gf.Quatf(1.0, 0.0, 0.0, 0.0))
  static let physics_jointEnabled = Usd.Property<Bool>("physics:jointEnabled", .bool, true)
  static let physics_collisionEnabled = Usd.Property<Bool>("physics:collisionEnabled", .bool, false)
  static let physics_excludeFromArticulation = Usd.UniformProperty<Bool>("physics:excludeFromArticulation", .bool, false)
  static let physics_breakForce = Usd.Property<Float>("physics:breakForce", .float, .infinity)
  static let physics_breakTorque = Usd.Property<Float>("physics:breakTorque", .float, .infinity)
}

extension UsdPhysics.Joint: UsdPhysics.JointSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("PhysicsJoint")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Physics.Keys where Holder: UsdPhysics.JointSchema
{
  /// Relationship to any UsdGeomXformable.
  var body0: Usd.RelationshipKey
  {
    UsdPhysicsJointKeys.physics_body0
  }

  /// Relationship to any UsdGeomXformable.
  var body1: Usd.RelationshipKey
  {
    UsdPhysicsJointKeys.physics_body1
  }

  /// Relative position of the joint frame to body0's frame.
  var localPos0: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsJointKeys.physics_localPos0
  }

  /// Relative orientation of the joint frame to body0's frame.
  var localRot0: Usd.Property<Gf.Quatf>
  {
    UsdPhysicsJointKeys.physics_localRot0
  }

  /// Relative position of the joint frame to body1's frame.
  var localPos1: Usd.Property<Gf.Vec3f>
  {
    UsdPhysicsJointKeys.physics_localPos1
  }

  /// Relative orientation of the joint frame to body1's frame.
  var localRot1: Usd.Property<Gf.Quatf>
  {
    UsdPhysicsJointKeys.physics_localRot1
  }

  /// Determines if the joint is enabled.
  var jointEnabled: Usd.Property<Bool>
  {
    UsdPhysicsJointKeys.physics_jointEnabled
  }

  /// Determines if the jointed subtrees should collide or not.
  var collisionEnabled: Usd.Property<Bool>
  {
    UsdPhysicsJointKeys.physics_collisionEnabled
  }

  /// Determines if the joint can be included in an Articulation.
  var excludeFromArticulation: Usd.UniformProperty<Bool>
  {
    UsdPhysicsJointKeys.physics_excludeFromArticulation
  }

  /// Joint break force. If set, joint is to break when this force limit is reached. (Used for linear
  /// DOFs.) Units: mass * distance / second / second
  var breakForce: Usd.Property<Float>
  {
    UsdPhysicsJointKeys.physics_breakForce
  }

  /// Joint break torque. If set, joint is to break when this torque limit is reached. (Used for
  /// angular DOFs.) Units: mass * distance * distance / second / second
  var breakTorque: Usd.Property<Float>
  {
    UsdPhysicsJointKeys.physics_breakTorque
  }
}

/* ----- PhysicsRevoluteJoint. ----- */

public typealias UsdPhysicsRevoluteJoint = Pixar.UsdPhysicsRevoluteJoint

public extension UsdPhysics
{
  /// Predefined revolute joint type (rotation along revolute joint axis is permitted.)
  typealias RevoluteJoint = UsdPhysicsRevoluteJoint
}

public extension UsdPhysics.RevoluteJoint
{
  /// The values the schema allows for `physics:axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdPhysicsRevoluteJointKeys
{
  static let physics_axis = Usd.UniformProperty<UsdPhysics.RevoluteJoint.Axis>("physics:axis", .token, .x)
  static let physics_lowerLimit = Usd.Property<Float>("physics:lowerLimit", .float, -.infinity)
  static let physics_upperLimit = Usd.Property<Float>("physics:upperLimit", .float, .infinity)
}

extension UsdPhysics.RevoluteJoint: UsdPhysics.JointSchema, Usd.ConcreteSchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsRevoluteJoint")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.RevoluteJoint
{
  /// Joint axis.
  var axis: Usd.UniformProperty<UsdPhysics.RevoluteJoint.Axis>
  {
    UsdPhysicsRevoluteJointKeys.physics_axis
  }

  /// Lower limit. Units: degrees. -inf means not limited in negative direction.
  var lowerLimit: Usd.Property<Float>
  {
    UsdPhysicsRevoluteJointKeys.physics_lowerLimit
  }

  /// Upper limit. Units: degrees. inf means not limited in positive direction.
  var upperLimit: Usd.Property<Float>
  {
    UsdPhysicsRevoluteJointKeys.physics_upperLimit
  }
}

/* ----- PhysicsPrismaticJoint. ----- */

public typealias UsdPhysicsPrismaticJoint = Pixar.UsdPhysicsPrismaticJoint

public extension UsdPhysics
{
  /// Predefined prismatic joint type (translation along prismatic joint axis is permitted.)
  typealias PrismaticJoint = UsdPhysicsPrismaticJoint
}

public extension UsdPhysics.PrismaticJoint
{
  /// The values the schema allows for `physics:axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdPhysicsPrismaticJointKeys
{
  static let physics_axis = Usd.UniformProperty<UsdPhysics.PrismaticJoint.Axis>("physics:axis", .token, .x)
  static let physics_lowerLimit = Usd.Property<Float>("physics:lowerLimit", .float, -.infinity)
  static let physics_upperLimit = Usd.Property<Float>("physics:upperLimit", .float, .infinity)
}

extension UsdPhysics.PrismaticJoint: UsdPhysics.JointSchema, Usd.ConcreteSchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsPrismaticJoint")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.PrismaticJoint
{
  /// Joint axis.
  var axis: Usd.UniformProperty<UsdPhysics.PrismaticJoint.Axis>
  {
    UsdPhysicsPrismaticJointKeys.physics_axis
  }

  /// Lower limit. Units: distance. -inf means not limited in negative direction.
  var lowerLimit: Usd.Property<Float>
  {
    UsdPhysicsPrismaticJointKeys.physics_lowerLimit
  }

  /// Upper limit. Units: distance. inf means not limited in positive direction.
  var upperLimit: Usd.Property<Float>
  {
    UsdPhysicsPrismaticJointKeys.physics_upperLimit
  }
}

/* ----- PhysicsSphericalJoint. ----- */

public typealias UsdPhysicsSphericalJoint = Pixar.UsdPhysicsSphericalJoint

public extension UsdPhysics
{
  /// Predefined spherical joint type (Removes linear degrees of freedom, cone limit may restrict the
  /// motion in a given range.) It allows two limit values, which when equal create a circular, else
  /// an elliptic cone limit around the limit axis.
  typealias SphericalJoint = UsdPhysicsSphericalJoint
}

public extension UsdPhysics.SphericalJoint
{
  /// The values the schema allows for `physics:axis`.
  struct Axis: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let x = Self("X")
    public static let y = Self("Y")
    public static let z = Self("Z")

    public static let allCases: [Self] = [.x, .y, .z]
  }
}

private enum UsdPhysicsSphericalJointKeys
{
  static let physics_axis = Usd.UniformProperty<UsdPhysics.SphericalJoint.Axis>("physics:axis", .token, .x)
  static let physics_coneAngle0Limit = Usd.Property<Float>("physics:coneAngle0Limit", .float, -1.0)
  static let physics_coneAngle1Limit = Usd.Property<Float>("physics:coneAngle1Limit", .float, -1.0)
}

extension UsdPhysics.SphericalJoint: UsdPhysics.JointSchema, Usd.ConcreteSchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsSphericalJoint")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.SphericalJoint
{
  /// Cone limit axis.
  var axis: Usd.UniformProperty<UsdPhysics.SphericalJoint.Axis>
  {
    UsdPhysicsSphericalJointKeys.physics_axis
  }

  /// Cone limit from the primary joint axis in the local0 frame toward the next axis. (Next axis of X
  /// is Y, and of Z is X.) A negative value means not limited. Units: degrees.
  var coneAngle0Limit: Usd.Property<Float>
  {
    UsdPhysicsSphericalJointKeys.physics_coneAngle0Limit
  }

  /// Cone limit from the primary joint axis in the local0 frame toward the second to next axis. A
  /// negative value means not limited. Units: degrees.
  var coneAngle1Limit: Usd.Property<Float>
  {
    UsdPhysicsSphericalJointKeys.physics_coneAngle1Limit
  }
}

/* ----- PhysicsDistanceJoint. ----- */

public typealias UsdPhysicsDistanceJoint = Pixar.UsdPhysicsDistanceJoint

public extension UsdPhysics
{
  /// Predefined distance joint type (Distance between rigid bodies may be limited to given minimum or
  /// maximum distance.)
  typealias DistanceJoint = UsdPhysicsDistanceJoint
}

private enum UsdPhysicsDistanceJointKeys
{
  static let physics_minDistance = Usd.Property<Float>("physics:minDistance", .float, -1.0)
  static let physics_maxDistance = Usd.Property<Float>("physics:maxDistance", .float, -1.0)
}

extension UsdPhysics.DistanceJoint: UsdPhysics.JointSchema, Usd.ConcreteSchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsDistanceJoint")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.DistanceJoint
{
  /// Minimum distance. If attribute is negative, the joint is not limited. Units: distance.
  var minDistance: Usd.Property<Float>
  {
    UsdPhysicsDistanceJointKeys.physics_minDistance
  }

  /// Maximum distance. If attribute is negative, the joint is not limited. Units: distance.
  var maxDistance: Usd.Property<Float>
  {
    UsdPhysicsDistanceJointKeys.physics_maxDistance
  }
}

/* ----- PhysicsFixedJoint. ----- */

public typealias UsdPhysicsFixedJoint = Pixar.UsdPhysicsFixedJoint

public extension UsdPhysics
{
  /// Predefined fixed joint type (All degrees of freedom are removed.)
  typealias FixedJoint = UsdPhysicsFixedJoint
}

extension UsdPhysics.FixedJoint: UsdPhysics.JointSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("PhysicsFixedJoint")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

/* ----- PhysicsLimitAPI. ----- */

public typealias UsdPhysicsLimitAPI = Pixar.UsdPhysicsLimitAPI

public extension UsdPhysics
{
  /// The PhysicsLimitAPI can be applied to a PhysicsJoint and will restrict the movement along an
  /// axis. PhysicsLimitAPI is a multipleApply schema: The PhysicsJoint can be restricted along
  /// "transX", "transY", "transZ", "rotX", "rotY", "rotZ", "distance". Setting these as a
  /// multipleApply schema TfToken name will define the degree of freedom the PhysicsLimitAPI is
  /// applied to. Note that if the low limit is higher than the high limit, motion along this axis is
  /// considered locked.
  typealias LimitAPI = UsdPhysicsLimitAPI
}

private enum UsdPhysicsLimitAPIKeys
{
  static let physics_low = Usd.Property<Float>("limit:__INSTANCE_NAME__:physics:low", .float, -.infinity)
  static let physics_high = Usd.Property<Float>("limit:__INSTANCE_NAME__:physics:high", .float, .infinity)
}

extension UsdPhysics.LimitAPI: Usd.MultipleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsLimitAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdPhysics.LimitAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.LimitAPI
{
  /// Lower limit. Units: degrees or distance depending on trans or rot axis applied to. -inf means
  /// not limited in negative direction.
  var low: Usd.Property<Float>
  {
    UsdPhysicsLimitAPIKeys.physics_low
  }

  /// Upper limit. Units: degrees or distance depending on trans or rot axis applied to. inf means not
  /// limited in positive direction.
  var high: Usd.Property<Float>
  {
    UsdPhysicsLimitAPIKeys.physics_high
  }
}

/* ----- PhysicsDriveAPI. ----- */

public typealias UsdPhysicsDriveAPI = Pixar.UsdPhysicsDriveAPI

public extension UsdPhysics
{
  /// The PhysicsDriveAPI when applied to any joint primitive will drive the joint towards a given
  /// target. The PhysicsDriveAPI is a multipleApply schema: drive can be set per axis "transX",
  /// "transY", "transZ", "rotX", "rotY", "rotZ" or its "linear" for prismatic joint or "angular" for
  /// revolute joints. Setting these as a multipleApply schema TfToken name will define the degree of
  /// freedom the DriveAPI is applied to. Each drive is an implicit force-limited damped spring: Force
  /// or acceleration = stiffness * (targetPosition - position) + damping * (targetVelocity -
  /// velocity)
  typealias DriveAPI = UsdPhysicsDriveAPI
}

public extension UsdPhysics.DriveAPI
{
  /// The values the schema allows for `drive:__INSTANCE_NAME__:physics:type`.
  struct TypeName: Usd.TokenValue
  {
    public let token: Tf.Token

    public init(_ token: Tf.Token)
    {
      self.token = token
    }

    public static let force = Self("force")
    public static let acceleration = Self("acceleration")

    public static let allCases: [Self] = [.force, .acceleration]
  }
}

private enum UsdPhysicsDriveAPIKeys
{
  static let physics_type = Usd.UniformProperty<UsdPhysics.DriveAPI.TypeName>("drive:__INSTANCE_NAME__:physics:type", .token, .force)
  static let physics_maxForce = Usd.Property<Float>("drive:__INSTANCE_NAME__:physics:maxForce", .float, .infinity)
  static let physics_targetPosition = Usd.Property<Float>("drive:__INSTANCE_NAME__:physics:targetPosition", .float, 0.0)
  static let physics_targetVelocity = Usd.Property<Float>("drive:__INSTANCE_NAME__:physics:targetVelocity", .float, 0.0)
  static let physics_damping = Usd.Property<Float>("drive:__INSTANCE_NAME__:physics:damping", .float, 0.0)
  static let physics_stiffness = Usd.Property<Float>("drive:__INSTANCE_NAME__:physics:stiffness", .float, 0.0)
}

extension UsdPhysics.DriveAPI: Usd.MultipleApplySchema, Usd.Namespaces.HasPhysics
{
  public static let schemaType = Tf.Token("PhysicsDriveAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  public var instanceName: Tf.Token
  {
    GetName()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim, _ instance: Tf.Token) -> UsdPhysics.DriveAPI
  {
    Apply(prim, instance)
  }
}

public extension Usd.Properties.Physics.Keys where Holder == UsdPhysics.DriveAPI
{
  /// Drive spring is for the acceleration at the joint (rather than the force).
  var type: Usd.UniformProperty<UsdPhysics.DriveAPI.TypeName>
  {
    UsdPhysicsDriveAPIKeys.physics_type
  }

  /// Maximum force that can be applied to drive. Units: if linear drive:
  /// mass*DIST_UNITS/second/second if angular drive: mass*DIST_UNITS*DIST_UNITS/second/second inf
  /// means not limited. Must be non-negative.
  var maxForce: Usd.Property<Float>
  {
    UsdPhysicsDriveAPIKeys.physics_maxForce
  }

  /// Target value for position. Units: if linear drive: distance if angular drive: degrees.
  var targetPosition: Usd.Property<Float>
  {
    UsdPhysicsDriveAPIKeys.physics_targetPosition
  }

  /// Target value for velocity. Units: if linear drive: distance/second if angular drive:
  /// degrees/second.
  var targetVelocity: Usd.Property<Float>
  {
    UsdPhysicsDriveAPIKeys.physics_targetVelocity
  }

  /// Damping of the drive. Units: if linear drive: mass/second If angular drive:
  /// mass*DIST_UNITS*DIST_UNITS/second/degrees.
  var damping: Usd.Property<Float>
  {
    UsdPhysicsDriveAPIKeys.physics_damping
  }

  /// Stiffness of the drive. Units: if linear drive: mass/second/second if angular drive:
  /// mass*DIST_UNITS*DIST_UNITS/degrees/second/second.
  var stiffness: Usd.Property<Float>
  {
    UsdPhysicsDriveAPIKeys.physics_stiffness
  }
}

/* ----- PhysicsArticulationRootAPI. ----- */

public typealias UsdPhysicsArticulationRootAPI = Pixar.UsdPhysicsArticulationRootAPI

public extension UsdPhysics
{
  /// PhysicsArticulationRootAPI can be applied to a scene graph node, and marks the subtree rooted
  /// here for inclusion in one or more reduced coordinate articulations. For floating articulations,
  /// this should be on the root body. For fixed articulations (robotics jargon for e.g. a robot arm
  /// for welding that is bolted to the floor), this API can be on a direct or indirect parent of the
  /// root joint which is connected to the world, or on the joint itself..
  typealias ArticulationRootAPI = UsdPhysicsArticulationRootAPI
}

extension UsdPhysics.ArticulationRootAPI: Usd.SingleApplySchema
{
  public static let schemaType = Tf.Token("PhysicsArticulationRootAPI")

  public var prim: Usd.Prim
  {
    GetPrim()
  }

  @discardableResult
  public static func apply(_ prim: Usd.Prim) -> UsdPhysics.ArticulationRootAPI
  {
    Apply(prim)
  }
}
