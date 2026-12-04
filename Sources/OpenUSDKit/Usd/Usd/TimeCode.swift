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

#if canImport(Usd)
  import Usd
#else
  import OpenUSD
#endif

public typealias UsdTimeCode = Pixar.UsdTimeCode

public extension Usd
{
  /// A time on a stage, or the default value that holds when nothing is animated.
  ///
  /// Write a number wherever one is wanted, as in `ball.attributes.radius.get(Double.self, at: 12)`.
  typealias TimeCode = UsdTimeCode
}

#if canImport(Usd)
  extension UsdTimeCode: Comparable, Hashable
  {
    public func hash(into hasher: inout Hasher)
    {
      hasher.combine(IsDefault())

      if !IsDefault()
      {
        hasher.combine(GetValue())
        hasher.combine(IsPreTime())
      }
    }
  }

  extension UsdTimeCode: CustomStringConvertible
  {
    public var description: String
    {
      IsDefault() ? "default" : (IsPreTime() ? "just before " : "") + "\(GetValue())"
    }
  }

  extension UsdTimeCode: ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral
  {
    public init(floatLiteral time: Double)
    {
      self.init(time)
    }

    public init(integerLiteral time: Int)
    {
      self.init(Double(time))
    }
  }

  extension UsdTimeCode: @unchecked Sendable {}
#endif
