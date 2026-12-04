import Foundation
import OpenUSDKit

extension UsdView
{
  /**
   * Declaratively author Universal Scene Description,
   * in a similiar fashion to how one may interface with
   * APIs such as SwiftUI, and save the stage to disk. */
  func declareScene()
  {
    Usd.Stage.createNew("\(documentsDirPath())/DeclarativeOpenUSDKit", ext: .usda)
      .define
      {
        UsdGeom.Xform.define("Hello")
        {
          UsdGeom.Sphere.define("World")
            .set(\.radius, to: 0.5)

          UsdGeom.Cube.define("Box")
            .set(\.size, to: 1)
            .translate(2, 0, 0)

          UsdGeom.Cone.define("Cone")
            .set(\.primvars.displayColor, to: [Gf.Vec3f(1, 0.2, 0.1)])
            .translate(-2, 0, 0)
        }

        UsdLux.DistantLight.define("Sun")
          .set(\.inputs.intensity, to: 5000)
          .rotate(-45, 30, 0)
      }
      .set(doc: "SwiftUSD v\(Pixar.version) | Declarative API")
      .save()
  }
}
