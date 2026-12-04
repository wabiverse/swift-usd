/* ----------------------------------------------------------------
 * :: :  M  E  T  A  V  E  R  S  E  :                            ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org/license.
 *
 *                                        Copyright (C) 2016 Pixar.
 *         Copyright (C) 2024 Wabi Foundation. All Rights Reserved.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

import CxxStdlib
import Foundation
#if canImport(Sdf)
  import Sdf
#else
  import OpenUSD
#endif

public typealias SdfAssetPath = Pixar.SdfAssetPath

public extension Sdf
{
  typealias AssetPath = SdfAssetPath
}

public extension Sdf.AssetPath
{
  init(_ path: String)
  {
    self = path.withCString { Overlay.MakeAssetPath($0) }
  }
}

extension Sdf.AssetPath: ExpressibleByStringLiteral
{
  public init(stringLiteral path: String)
  {
    self.init(path)
  }
}

#if canImport(Sdf)
  public extension Sdf.AssetPath
  {
    /// The path as it was written.
    var path: String
    {
      String(cString: Overlay.GetAssetPathText(self))
    }

    /// Where the path was found, or empty when it was not resolved.
    var resolvedPath: String
    {
      String(cString: Overlay.GetAssetPathResolvedText(self))
    }
  }

  extension SdfAssetPath: Comparable, Hashable
  {
    public func hash(into hasher: inout Hasher)
    {
      hasher.combine(path)
    }
  }

  extension SdfAssetPath: CustomStringConvertible
  {
    public var description: String
    {
      path
    }
  }
#endif

#if !canImport(Ar)
extension Overlay
{
  public static func MakeAssetPath(_ path: UnsafePointer<CChar>) -> Sdf.AssetPath
  {
    Sdf.AssetPath(std.string(path))
  }
}
#endif
