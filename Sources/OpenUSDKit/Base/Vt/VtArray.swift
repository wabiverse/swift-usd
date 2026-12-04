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

#if canImport(Gf)
  import Gf
  import Vt
#else
  import OpenUSD
#endif

#if canImport(Vt)
  public extension Vt
  {
    /// What lets openusd's arrays be used as swift collections, and written as literals.
    protocol ArrayValue: RandomAccessCollection, ExpressibleByArrayLiteral where Index == Int, ArrayLiteralElement == Element
    {
      func size() -> Int

      /// Read only access to the shared storage.
      static func pointer(_ array: Self) -> UnsafePointer<Element>?

      /// One copy from a contiguous buffer.
      static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    }
  }

  public extension Vt.ArrayValue
  {
    init<S: Sequence>(_ elements: S) where S.Element == Element
    {
      self = ContiguousArray(elements).withUnsafeBufferPointer { Self.copy($0.baseAddress, $0.count) }
    }

    init(arrayLiteral elements: Element...)
    {
      self.init(elements)
    }

    var startIndex: Int
    {
      0
    }

    var endIndex: Int
    {
      size()
    }

    subscript(position: Int) -> Element
    {
      precondition(position >= 0 && position < size(), "index out of range")

      return Self.pointer(self)![position]
    }

    func withContiguousStorageIfAvailable<R>(_ body: (UnsafeBufferPointer<Element>) throws -> R) rethrows -> R?
    {
      try body(UnsafeBufferPointer(start: Self.pointer(self), count: size()))
    }
  }
#endif

#if canImport(Vt)
  public extension Vt.ArrayValue where Self: Equatable, Element: Equatable
  {
    static func == (lhs: Self, rhs: Self) -> Bool
    {
      lhs.elementsEqual(rhs)
    }
  }

  public extension Vt.ArrayValue where Self: Hashable, Element: Hashable
  {
    func hash(into hasher: inout Hasher)
    {
      hasher.combine(count)

      for element in self
      {
        hasher.combine(element)
      }
    }
  }

  public extension Vt.ArrayValue where Self: CustomStringConvertible
  {
    var description: String
    {
      "[" + map { "\($0)" }.joined(separator: ", ") + "]"
    }
  }
#endif

#if !canImport(Gf)
  public extension Overlay
  {
    /// read only access to the shared storage.
    static func cdata<T: __Overlay.VtArray_Sequence>(_ array: T) -> UnsafePointer<T.ElementType>?
    {
      array.__cdataUnsafe()
    }

    /// one copy from a contiguous buffer.
    static func vtArray<T: __Overlay.VtArrayProtocol>(_ src: UnsafePointer<T.ElementType>?, _ count: Int) -> T
    {
      guard let src, count > 0 else { return T() }
      return T(UnsafeBufferPointer(start: src, count: count))
    }
  }
#endif
