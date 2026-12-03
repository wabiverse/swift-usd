//
// UsdPython.swift
//
// the pxr python modules, compiled into the executable that embeds python
//

import Foundation
import PyModules

public enum UsdPython
{
  /// the folder the pxr package is in, for python's search path
  /// swift-bundler puts the resources of a bundle one folder deeper inside an app
  public static var path: String
  {
    let pxr = Bundle.module.path(forResource: "pxr", ofType: nil)
      ?? Bundle.module.path(forResource: "Contents/Resources/pxr", ofType: nil)

    return pxr.map { ($0 as NSString).deletingLastPathComponent } ?? Bundle.module.bundlePath
  }

  /// adds the pxr modules to the interpreter, call it before python starts
  public static func addModules()
  {
    UsdPythonAddModules()
  }
}
