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

import Foundation
import XCTest
@testable import OpenUSDKit

/// the namespace the readme adds.
private struct Studio: Usd.Namespace
{
  let film = Film()

  struct Film: Usd.Namespace
  {
    let grain = Usd.Property<Float>(0.1)
    let tint = Usd.Property(Gf.Vec3f(1, 1, 1), type: .color3f)
  }
}

private extension Usd.Properties
{
  var studio: Studio { .shared }
}

/// the examples in the readme, written the same way, so the readme can not drift from the api.
final class ReadmeTests: XCTestCase
{
  override func setUp()
  {
    _ = TestPlugins.ready
  }

  private func text(_ stage: UsdStage) -> String
  {
    var text = ""
    stage.exportToString(&text)

    return text
  }

  func testDeclarativeStage() throws
  {
    let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
    defer { try? FileManager.default.removeItem(at: folder) }

    let file = folder.appendingPathComponent("HelloWorldExample.usd").path

    Usd.Stage.createNew(file)
    {
      UsdGeom.Xform.define("Hello")
      {
        UsdGeom.Sphere.define("World")
          .set(\.radius, to: 2)
          .set(\.primvars.displayColor, to: [[1, 0.2, 0.1]])
          .translate(0, 1, 0)
      }

      UsdLux.SphereLight.define("Light")
        .set(\.inputs.intensity, to: 500)
        .apply(UsdLux.ShapingAPI.self) { $0.inputs.shaping.focus = 2 }
    }
    .set(doc: "Hello World Example (Swift)!")
    .save()

    let stage = Usd.Stage.open(file)
    let sphere = UsdGeom.Sphere.get(stage, path: "/Hello/World")
    let light = UsdLux.SphereLight.get(stage, path: "/Light")

    XCTAssertTrue(sphere.isValid)
    XCTAssertEqual(sphere.radius, 2)
    XCTAssertEqual(sphere.primvars.displayColor?.count, 1)
    XCTAssertEqual(light.inputs.intensity, 500)
    XCTAssertEqual(light.prim.as(UsdLux.ShapingAPI.self)?.inputs.shaping.focus, 2)
  }

  func testProperties()
  {
    let stage = Usd.Stage.createInMemory()
    let light = UsdLux.SphereLight.define(stage, path: "/Light")

    light.inputs.radius = 0.5
    light.at(24).inputs.intensity = 900
    light.timeSamples.inputs.intensity = [1: 0, 24: 900]

    XCTAssertTrue(light.attributes.inputs.intensity.hasAuthoredValue)
    XCTAssertEqual(light.names.inputs.intensity.string, "inputs:intensity")
    XCTAssertEqual(light.timeSamples.inputs.intensity, [1: 0, 24: 900])

    let mesh = UsdGeom.Mesh.define(stage, path: "/Mesh")

    mesh.points = [[0, 0, 0], [1, 0, 0], [0, 1, 0]]
    XCTAssertEqual(mesh.points?.count, 3)

    mesh.subdivisionScheme = .none
    XCTAssertEqual(mesh.subdivisionScheme, .none)

    mesh.points = nil
    XCTAssertNil(mesh.points)
    XCTAssertFalse(mesh.attributes.points.hasAuthoredValue)

    let authored = mesh.attributes.filter(\.hasAuthoredValue).map(\.name.string)
    XCTAssertEqual(authored, ["subdivisionScheme"])
  }

  func testNamespace()
  {
    let stage = Usd.Stage.createInMemory()
    let camera = UsdGeom.Camera.define(stage, path: "/Camera")

    camera.studio.film.grain = 0.5
    camera.at(24).studio.film.grain = 1

    XCTAssertEqual(camera.studio.film.grain, 0.5)
    XCTAssertEqual(camera.timeSamples.studio.film.grain, [24: 1])
    XCTAssertEqual(camera.names.studio.film.tint.string, "studio:film:tint")
    XCTAssertTrue(text(stage).contains("custom float studio:film:grain = 0.5"))
  }
}
