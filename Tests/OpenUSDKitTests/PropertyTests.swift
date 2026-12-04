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

import XCTest
@testable import OpenUSDKit

/// properties no schema knows about.
private struct Studio: Usd.Namespace
{
  let approved = Usd.UniformProperty(false)
  let film = Film()
  let cameras = Usd.RelationshipKey()

  struct Film: Usd.Namespace
  {
    let grain = Usd.Property<Float>(0.1)
    let tint = Usd.Property(Gf.Vec3f(1, 1, 1), type: .color3f)
    let note = Usd.Property<String?>()
    let odd = Usd.Property<Float>(2, name: "film_odd")
  }
}

private struct StudioPrimvars: Usd.Namespace
{
  static let namespace = "primvars:studio"

  let wear = Usd.Property<Vt.FloatArray?>()
}

private extension Usd.Properties
{
  var studio: Studio { .shared }
}

private extension Usd.Properties.Primvars
{
  var studio: StudioPrimvars { .shared }
}

final class PropertyTests: XCTestCase
{
  private var stage: UsdStage!

  override func setUp()
  {
    _ = TestPlugins.ready
    stage = Usd.Stage.createInMemory()
  }

  private var text: String
  {
    var text = ""
    stage.exportToString(&text)

    return text
  }

  func testValues()
  {
    let light = UsdLux.SphereLight.define(stage, path: "/Light")
    XCTAssertEqual(light.inputs.radius, 0.5)
    XCTAssertFalse(light.attributes.inputs.radius.hasAuthoredValue)

    light.inputs.radius = 2
    light.inputs.radius += 1
    light.inputs.color = Gf.Vec3f(1, 0, 0)

    XCTAssertEqual(light.inputs.radius, 3)
    XCTAssertEqual(light.inputs.color, Gf.Vec3f(1, 0, 0))
    XCTAssertTrue(light.attributes.inputs.radius.hasAuthoredValue)
    XCTAssertTrue(text.contains("float inputs:radius = 3"))
  }

  func testNamespaces()
  {
    let light = UsdLux.SphereLight.define(stage, path: "/Light")
    let shaping = light.apply(UsdLux.ShapingAPI.self)

    shaping.inputs.shaping.focus = 2

    let cone = shaping.inputs.shaping.cone
    cone.angle = 30

    XCTAssertTrue(light.prim.has(UsdLux.ShapingAPI.self))
    XCTAssertEqual(light.prim.as(UsdLux.ShapingAPI.self)?.inputs.shaping.cone.angle, 30)
    XCTAssertEqual(UsdLux.ShapingAPI.names.inputs.shaping.focus.string, "inputs:shaping:focus")
    XCTAssertTrue(text.contains("float inputs:shaping:focus = 2"))
  }

  func testNameThatIsAlsoANamespace()
  {
    let camera = UsdGeom.Camera.define(stage, path: "/Camera")
    camera.exposure = 1.5
    camera.exposure.fStop = 8

    let exposure = camera.exposure
    XCTAssertEqual(exposure, 1.5)
    XCTAssertEqual(camera.exposure.fStop, 8)
    XCTAssertEqual(camera.names.exposure.string, "exposure")
    XCTAssertEqual(camera.names.exposure.fStop.string, "exposure:fStop")
  }

  func testTime()
  {
    let ball = UsdGeom.Sphere.define(stage, path: "/Ball")
    ball.at(1).radius = 1
    ball.at(3).radius = 3

    XCTAssertEqual(ball.at(2).radius, 2)
    XCTAssertEqual(ball.timeSamples.radius, [1: 1, 3: 3])
    XCTAssertEqual(ball.attributes.radius.timeSamples, [1, 3])

    ball.timeSamples.radius = [3: 4, 5: 5]
    XCTAssertEqual(ball.timeSamples.radius, [3: 4, 5: 5])

    ball.attributes.radius.clear()
    XCTAssertEqual(ball.radius, 1)
    XCTAssertTrue(ball.timeSamples.radius.isEmpty)
  }

  func testNilClears()
  {
    let mesh = UsdGeom.Mesh.define(stage, path: "/Mesh")
    XCTAssertNil(mesh.points)

    mesh.points = [Gf.Vec3f(0, 0, 0), Gf.Vec3f(1, 0, 0)]
    XCTAssertEqual(mesh.points?.count, 2)
    XCTAssertEqual(mesh.points?.last, Gf.Vec3f(1, 0, 0))

    mesh.points = nil
    XCTAssertNil(mesh.points)
    XCTAssertFalse(text.contains("points ="))
  }

  func testNilAuthorsNothing()
  {
    let prim = stage.definePrim("/Plain")
    prim.studio.film.note = nil
    prim.studio.cameras = []

    XCTAssertFalse(text.contains("studio"))
  }

  func testTokens()
  {
    let mesh = UsdGeom.Mesh.define(stage, path: "/Mesh")
    XCTAssertEqual(mesh.subdivisionScheme, .catmullClark)

    mesh.subdivisionScheme = .loop
    XCTAssertEqual(mesh.subdivisionScheme, "loop")

    mesh.subdivisionScheme = "mine"
    XCTAssertEqual("\(mesh.subdivisionScheme)", "mine")
    XCTAssertTrue(UsdGeom.Mesh.SubdivisionScheme.allCases.contains(.bilinear))
  }

  func testRelationships()
  {
    let joint = UsdPhysics.FixedJoint.define(stage, path: "/Joint")
    joint.physics.body0 = [Sdf.Path("/A")]

    XCTAssertEqual(joint.physics.body0, [Sdf.Path("/A")])
    XCTAssertTrue(joint.relationships.physics.body0.IsValid())
    XCTAssertTrue(text.contains("rel physics:body0 = </A>"))
  }

  func testAppliedManyTimes()
  {
    let joint = UsdPhysics.PrismaticJoint.define(stage, path: "/Joint")
    let drive = joint.apply(UsdPhysics.DriveAPI.self, "linear")
    drive.physics.stiffness = 100

    XCTAssertEqual(drive.names.physics.stiffness.string, "drive:linear:physics:stiffness")
    XCTAssertEqual(joint.prim.as(UsdPhysics.DriveAPI.self, Tf.Token("linear"))?.physics.stiffness, 100)
    XCTAssertTrue(text.contains("float drive:linear:physics:stiffness = 100"))
  }

  func testCollections()
  {
    let light = UsdLux.SphereLight.define(stage, path: "/Light")
    XCTAssertEqual(light.collection.lightLink.includeRoot, true)

    light.collection.lightLink.includes = [Sdf.Path("/World")]
    XCTAssertTrue(text.contains("rel collection:lightLink:includes = </World>"))
  }

  func testOwnNamespace()
  {
    let camera = UsdGeom.Camera.define(stage, path: "/Camera")
    let prim = camera.prim

    XCTAssertEqual(prim.studio.film.grain, 0.1)
    XCTAssertFalse(prim.studio.approved)

    prim.studio.film.grain = 0.5
    camera.at(24).studio.film.grain = 1
    camera.studio.film.tint = Gf.Vec3f(1, 0.5, 0)
    camera.studio.film.note = "keep"
    camera.studio.film.odd = 3
    camera.studio.approved = true
    camera.studio.cameras = [camera.path]

    XCTAssertEqual(camera.studio.film.grain, 0.5)
    XCTAssertEqual(prim.at(24).studio.film.grain, 1)
    XCTAssertEqual(prim.studio.film.note, "keep")
    XCTAssertEqual(UsdGeom.Camera.names.studio.film.tint.string, "studio:film:tint")

    let text = text
    XCTAssertTrue(text.contains("custom float studio:film:grain = 0.5"))
    XCTAssertTrue(text.contains("custom color3f studio:film:tint = (1, 0.5, 0)"))
    XCTAssertTrue(text.contains("custom uniform bool studio:approved = 1"))
    XCTAssertTrue(text.contains("custom string studio:film:note = \"keep\""))
    XCTAssertEqual(prim.names.studio.film.odd.string, "studio:film:film_odd")
  }

  func testOwnPrimvars()
  {
    let mesh = UsdGeom.Mesh.define(stage, path: "/Mesh")
    mesh.primvars.studio.wear = [0, 0.5, 1]

    XCTAssertEqual(mesh.primvars.studio.wear.map(Array.init), [0, 0.5, 1])
    XCTAssertEqual(mesh.names.primvars.studio.wear.string, "primvars:studio:wear")
  }

  func testPrimsAreEqualByPath()
  {
    let a = stage.definePrim("/A/Mesh")
    let b = stage.definePrim("/B/Mesh")

    XCTAssertNotEqual(a, b)
    XCTAssertEqual(a, stage.getPrim(at: "/A/Mesh"))
    XCTAssertEqual(Set([a, b, a]).count, 2)
    XCTAssertNotEqual(a, Usd.Stage.createInMemory { Usd.Prim.define("A") { Usd.Prim.define("Mesh") } }.getPrim(at: "/A/Mesh"))
  }

  func testBuilder()
  {
    let bright = true

    let stage = Usd.Stage.createInMemory
    {
      UsdGeom.Xform.define("Hello")
      {
        UsdGeom.Sphere.define("World")
          .set(\.radius, to: 2)
          .set(\.radius, to: 3, at: 24)
          .set(\.primvars.displayColor, to: [Gf.Vec3f(1, 0, 0)])
          .translate(0, 1, 0)

        for i in 0 ..< 3
        {
          UsdGeom.Cube.define("Cube\(i)")
            .translate(Double(i), 0, 0)
        }

        if bright
        {
          UsdLux.SphereLight.define("Light")
            .set(\.inputs.intensity, to: 500)
            .apply(UsdLux.ShapingAPI.self) { $0.inputs.shaping.focus = 2 }
        }
      }
      .set(doc: "hello")

      Usd.Prim.define("Group")
    }

    XCTAssertEqual(stage.traverse().map(\.path.string), ["/Hello", "/Hello/World", "/Hello/Cube0", "/Hello/Cube1", "/Hello/Cube2",
                                                         "/Hello/Light", "/Group"])

    let world = UsdGeom.Sphere.get(stage, path: "/Hello/World")
    XCTAssertEqual(world.radius, 2)
    XCTAssertEqual(world.at(24).radius, 3)
    XCTAssertEqual(world.localTransformation().ExtractTranslation(), Gf.Vec3d(0, 1, 0))
    XCTAssertTrue(stage.getPrim(at: "/Hello/Light").has(UsdLux.ShapingAPI.self))

    world.define { UsdGeom.Cone.define("Cone") }
    XCTAssertTrue(stage.getPrim(at: "/Hello/World/Cone").is(UsdGeom.Cone.self))
    XCTAssertTrue(stage.getPrim(at: "/Hello/World/Cone").is(UsdGeom.Gprim.self))
    XCTAssertNil(stage.getPrim(at: "/Hello/World/Cone").as(UsdGeom.Sphere.self))
  }

  func testAttributes()
  {
    let ball = UsdGeom.Sphere.define(stage, path: "/Ball")
    XCTAssertTrue(ball.prim.attributes.contains { $0.name.string == "radius" })

    ball.attributes.radius.set(5.0, at: 12)
    XCTAssertEqual(ball.attributes.radius.get(Double.self, at: 12), 5)
    XCTAssertNil(ball.attributes.radius.get(String.self))
  }
}
