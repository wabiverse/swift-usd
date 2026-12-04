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

final class ValueTests: XCTestCase
{
  override func setUp()
  {
    _ = TestPlugins.ready
  }

  /// a value has to survive being coded, and be found in a set by an equal one.
  private func check<T: Codable & Hashable & CustomStringConvertible>(_ value: T, _ other: T, _ text: String, line: UInt = #line)
  {
    XCTAssertNotEqual(value, other)
    XCTAssertEqual(Set([value, other, value]).count, 2)
    XCTAssertEqual("\(value)", text)

    let coded = try? JSONDecoder().decode([T].self, from: JSONEncoder().encode([value]))
    XCTAssertEqual(coded, [value])
  }

  func testMath()
  {
    check(Gf.Vec2i(1, 2), [1, 3], "(1, 2)")
    check(Gf.Vec3i(1, 2, 3), [1, 2, 4], "(1, 2, 3)")
    check(Gf.Vec4i(1, 2, 3, 4), [1, 2, 3, 5], "(1, 2, 3, 4)")
    check(Gf.Vec2f(1, 0.5), [1, 2], "(1, 0.5)")
    check(Gf.Vec3f(1, 0.5, 3), [1, 2, 3], "(1, 0.5, 3)")
    check(Gf.Vec4f(1, 0.5, 3, 4), [1, 2, 3, 4], "(1, 0.5, 3, 4)")
    check(Gf.Vec2d(1, 0.5), [1, 2], "(1, 0.5)")
    check(Gf.Vec3d(1, 0.5, 3), [1, 2, 3], "(1, 0.5, 3)")
    check(Gf.Vec4d(1, 0.5, 3, 4), [1, 2, 3, 4], "(1, 0.5, 3, 4)")
    check(Gf.Vec2h(1, 0.5), [1, 2], "(1, 0.5)")
    check(Gf.Vec3h(1, 0.5, 3), [1, 2, 3], "(1, 0.5, 3)")
    check(Gf.Vec4h(1, 0.5, 3, 4), [1, 2, 3, 4], "(1, 0.5, 3, 4)")
    check(Gf.Half(0.5), 1, "0.5")
    check(Gf.TimeCode(12), 1.5, "12.0")
  }

  func testQuaternions()
  {
    // the real part comes first
    XCTAssertEqual(Gf.Quatf(1, 2, 3, 4).GetReal(), 1)
    XCTAssertEqual(Gf.Quatd(1, 2, 3, 4).components, [1, 2, 3, 4])

    check(Gf.Quath(1, 2, 3, 4), [1, 0, 0, 0], "(1, 2, 3, 4)")
    check(Gf.Quatf(1, 2, 3, 4), [1, 0, 0, 0], "(1, 2, 3, 4)")
    check(Gf.Quatd(1, 2, 3, 4), [1, 0, 0, 0], "(1, 2, 3, 4)")
  }

  func testMatrices()
  {
    check(Gf.Matrix2d(1, 2, 3, 4), [1, 0, 0, 1], "( (1, 2), (3, 4) )")
    check(Gf.Matrix3d(1, 2, 3, 4, 5, 6, 7, 8, 9), [1, 0, 0, 0, 1, 0, 0, 0, 1], "( (1, 2, 3), (4, 5, 6), (7, 8, 9) )")

    XCTAssertEqual("\(Gf.Matrix4d(1))", "( (1, 0, 0, 0), (0, 1, 0, 0), (0, 0, 1, 0), (0, 0, 0, 1) )")
  }

  func testArrays()
  {
    let points: Vt.Vec3fArray = [[0, 0, 0], [1, 2, 3]]

    XCTAssertEqual(points, Vt.Vec3fArray([Gf.Vec3f(0, 0, 0), Gf.Vec3f(1, 2, 3)]))
    XCTAssertNotEqual(points, [[0, 0, 0]])
    XCTAssertEqual(Set([points, points]).count, 1)
    XCTAssertEqual("\(points)", "[(0, 0, 0), (1, 2, 3)]")
    XCTAssertEqual(points.reduce(0) { $0 + $1[2] }, 3)
    XCTAssertTrue(Vt.IntArray().isEmpty)
  }

  func testPaths()
  {
    let path: Sdf.Path = "/World/Ball.radius"

    XCTAssertEqual(path, Sdf.Path("/World/Ball.radius"))
    XCTAssertEqual("\(path)", "/World/Ball.radius")
    XCTAssertEqual((["/C", "/A", "/B"] as [Sdf.Path]).sorted().map(\.string), ["/A", "/B", "/C"])
    XCTAssertEqual(Set<Sdf.Path>(["/A", "/A", "/B"]).count, 2)

    let file: Sdf.AssetPath = "./wood.png"
    XCTAssertEqual(file.path, "./wood.png")
    XCTAssertEqual(file.resolvedPath, "")
    XCTAssertEqual("\(file)", "./wood.png")

    let token: Tf.Token = "points"
    XCTAssertEqual("\(token)", "points")
    XCTAssertEqual(token, Tf.Token("points"))
  }

  func testTimeCodes()
  {
    let time: Usd.TimeCode = 12

    XCTAssertEqual(time, Usd.TimeCode(12))
    XCTAssertTrue(time < 12.5)
    XCTAssertTrue(Usd.TimeCode.Default() < time)
    XCTAssertEqual(Usd.TimeCode.Default(), .Default())
    XCTAssertEqual("\(Usd.TimeCode.Default())", "default")
    XCTAssertEqual(Set<Usd.TimeCode>([1, 1, 2, .Default(), .Default()]).count, 3)
  }

  func testPrimsOfAStageThatIsGone()
  {
    var stage: UsdStage? = Usd.Stage.createInMemory()
    let prim = stage!.definePrim("/A")
    let ball = UsdGeom.Sphere.define(stage!, path: "/Ball")
    let radius = ball.attributes.radius

    XCTAssertEqual(radius, ball.attributes.radius)
    stage = nil

    XCTAssertFalse(prim.IsValid())
    XCTAssertEqual(prim, prim)
    XCTAssertNotEqual(prim, ball.prim)
    XCTAssertEqual(Set([radius, radius]).count, 1)
  }
}
