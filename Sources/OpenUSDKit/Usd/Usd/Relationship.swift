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

#if canImport(Usd)
  import Sdf
  import Usd
#else
  import OpenUSD
#endif

public typealias UsdRelationship = Pixar.UsdRelationship

public extension Usd
{
  typealias Relationship = UsdRelationship
}

public extension Usd.Relationship
{
  /// The paths this relationship points at, setting them replaces what it pointed at before.
  var targets: [Sdf.Path]
  {
    get
    {
      var paths = Sdf.PathVector()
      _ = GetTargets(&paths)

      return (0 ..< Int(paths.size())).map { paths[$0] }
    }
    nonmutating set
    {
      var paths = Sdf.PathVector()

      for path in newValue
      {
        paths.push_back(path)
      }

      _ = SetTargets(paths)
    }
  }
}

public extension Usd.Relationship
{
  #if canImport(Usd)
    private borrowing func GetNameCopy() -> Tf.Token
    {
      __GetNameUnsafe().pointee
    }
  #endif

  /// The relationship's full name, its namespaces and all, like `material:binding`.
  var name: Tf.Token
  {
    #if canImport(Usd)
      GetNameCopy()
    #else
      GetName()
    #endif
  }
}

#if canImport(Usd)
  extension UsdRelationship: Hashable
  {
    public static func == (lhs: Self, rhs: Self) -> Bool
    {
      Overlay.IsSame(lhs, rhs)
    }

    public func hash(into hasher: inout Hasher)
    {
      hasher.combine(Overlay.GetHash(self))
    }
  }
#endif
