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

#if canImport(Gf)
  import Gf

  /// What a math type needs to be hashed, printed, coded and written as an array literal.
  ///
  /// The vectors swift has a `SIMD` type for get all of this from ``SIMD`` instead.
  public protocol GfComponents: Hashable, CustomStringConvertible, Codable, ExpressibleByArrayLiteral
    where ArrayLiteralElement == Component
  {
    associatedtype Component: BinaryFloatingPoint & Codable & LosslessStringConvertible

    /// How many numbers the value has.
    static var componentCount: Int { get }

    /// The numbers of the value in the order a usd file writes them.
    var components: [Component] { get }

    /// Makes a value from exactly ``componentCount`` numbers.
    init(components: [Component])
  }

  public extension GfComponents
  {
    init(arrayLiteral elements: Component...)
    {
      precondition(elements.count == Self.componentCount, "expected \(Self.componentCount) numbers")

      self.init(components: elements)
    }

    func hash(into hasher: inout Hasher)
    {
      for component in components
      {
        hasher.combine(component)
      }
    }

    var description: String
    {
      Gf.text(components)
    }

    init(from decoder: Decoder) throws
    {
      var container = try decoder.unkeyedContainer()
      var components = [Component]()

      while !container.isAtEnd
      {
        try components.append(container.decode(Component.self))
      }

      guard components.count == Self.componentCount
      else
      {
        throw DecodingError.dataCorruptedError(in: container, debugDescription: "expected \(Self.componentCount) numbers")
      }

      self.init(components: components)
    }

    func encode(to encoder: Encoder) throws
    {
      var container = encoder.unkeyedContainer()

      for component in components
      {
        try container.encode(component)
      }
    }
  }

  extension Gf
  {
    /// Numbers as a usd file writes them, where a matrix has one pair of parentheses for each row.
    static func text<T: LosslessStringConvertible>(_ numbers: some Sequence<T>, rows: Int = 1) -> String
    {
      let all = numbers.map
      { number in
        let text = number.description

        return text.hasSuffix(".0") ? String(text.dropLast(2)) : text
      }

      guard rows > 1 else { return "(" + all.joined(separator: ", ") + ")" }

      let width = all.count / rows

      return "( " + (0 ..< rows).map { "(" + all[$0 * width ..< ($0 + 1) * width].joined(separator: ", ") + ")" }.joined(separator: ", ") + " )"
    }
  }

  extension GfHalf: Hashable, CustomStringConvertible, Codable, ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral
  {
    public init(floatLiteral value: Float)
    {
      self.init(value)
    }

    public init(integerLiteral value: Int32)
    {
      self.init(Float(value))
    }

    public init(from decoder: Decoder) throws
    {
      try self.init(decoder.singleValueContainer().decode(Float.self))
    }

    public func encode(to encoder: Encoder) throws
    {
      var container = encoder.singleValueContainer()
      try container.encode(Float(self))
    }

    public static func == (lhs: Self, rhs: Self) -> Bool
    {
      Float(lhs) == Float(rhs)
    }

    public func hash(into hasher: inout Hasher)
    {
      hasher.combine(Float(self))
    }

    public var description: String
    {
      "\(Float(self))"
    }
  }

  public extension Float
  {
    /// Every half is exactly a float.
    init(_ half: Gf.Half)
    {
      self = Overlay.GetFloat(half)
    }
  }
#endif
