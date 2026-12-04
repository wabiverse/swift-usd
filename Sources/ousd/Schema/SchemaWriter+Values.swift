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

extension SchemaWriter
{
  /// the array types of the vt library, and what they hold.
  private static let arrays: [(name: String, element: String)] = [
    ("Bool", "Bool"), ("UChar", "UInt8"), ("Int", "Int32"), ("UInt", "UInt32"), ("Int64", "Int64"), ("UInt64", "UInt64"),
    ("Half", "Gf.Half"), ("Float", "Float"), ("Double", "Double"), ("TimeCode", "Gf.TimeCode"), ("Token", "Tf.Token"),
    ("Vec2i", "Gf.Vec2i"), ("Vec3i", "Gf.Vec3i"), ("Vec4i", "Gf.Vec4i"),
    ("Vec2h", "Gf.Vec2h"), ("Vec3h", "Gf.Vec3h"), ("Vec4h", "Gf.Vec4h"),
    ("Vec2f", "Gf.Vec2f"), ("Vec3f", "Gf.Vec3f"), ("Vec4f", "Gf.Vec4f"),
    ("Vec2d", "Gf.Vec2d"), ("Vec3d", "Gf.Vec3d"), ("Vec4d", "Gf.Vec4d"),
    ("Quath", "Gf.Quath"), ("Quatf", "Gf.Quatf"), ("Quatd", "Gf.Quatd"),
    ("Matrix2d", "Gf.Matrix2d"), ("Matrix3d", "Gf.Matrix3d"), ("Matrix4d", "Gf.Matrix4d"),
  ]

  /// the math types that have a file of their own.
  private static let written: Set = ["Vec2f", "Vec2d", "Vec3f", "Vec3d", "Vec3i", "Vec4d", "Matrix4d"]

  /// names for the value types, and how each is read from an attribute and written to one.
  static func values() -> String
  {
    let names = Dictionary(SchemaValueType.all.sorted { $0.key < $1.key }.filter { !$0.key.contains("frame") }.compactMap
    { _, type in
      type.swift.map { ($0, type.name) }
    }
    ) { first, second in
      // the plain name comes before the ones with a role
      [first, second].min { (Self.isRole($0) ? 1 : 0, $0) < (Self.isRole($1) ? 1 : 0, $1) }!
    }

    let math = arrays.map(\.element).filter { $0.hasPrefix("Gf.") }.map { String($0.dropFirst(3)) }.filter { !written.contains($0) }
    let scalars = arrays.map(\.element) + ["Sdf.AssetPath", "Sdf.PathExpression"]

    var text = header + """

    #if canImport(Usd)
      import Gf
      import Sdf
      import Tf
      import Usd
      import Vt
    #else
      import OpenUSD
    #endif

    \(math.map { "public typealias Gf\($0) = Pixar.Gf\($0)" }.joined(separator: "\n"))

    public extension Gf
    {
    \(math.map { "  typealias \($0) = Gf\($0)" }.joined(separator: "\n"))
    }

    \(arrays.map { "public typealias Vt\($0.name)Array = Pixar.Vt\($0.name)Array" }.joined(separator: "\n"))

    public extension Vt
    {
    \(arrays.map { "  typealias \($0.name)Array = Vt\($0.name)Array" }.joined(separator: "\n"))
    }

    public typealias SdfPathExpression = Pixar.SdfPathExpression

    public extension Sdf
    {
      typealias PathExpression = SdfPathExpression
    }

    """

    for (type, element) in scalars.map({ ($0, $0) }) + arrays.map({ ("Vt.\($0.name)Array", $0.element) })
    {
      let name = names[element]! + (type == element ? "" : "Array")

      // int64_t is a long on 64 bit linux and android, which swift's Int matches and its Int64, a long long there, does not
      if let native = ["Int64": "Int", "UInt64": "UInt"][type]
      {
        text += """

        extension \(type): UsdValue
        {
          public static var valueType: Sdf.ValueTypeNameType
          {
            .\(name)
          }

          public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> \(type)?
          {
            #if (os(Linux) || os(Android)) && _pointerBitWidth(_64)
              var value = \(native)()

              return attribute.Get(&value, time) ? \(type)(value) : nil
            #else
              var value = \(type)()

              return attribute.Get(&value, time) ? value : nil
            #endif
          }

          public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
          {
            #if (os(Linux) || os(Android)) && _pointerBitWidth(_64)
              attribute.Set(\(native)(self), time)
            #else
              attribute.Set(self, time)
            #endif
          }
        }

        """
        continue
      }

      text += """

      extension \(type.replacingOccurrences(of: ".", with: "")): UsdValue
      {
        public static var valueType: Sdf.ValueTypeNameType
        {
          .\(name)
        }

        public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> \(type)?
        {
          var value = \(type)(\(type == "Gf.TimeCode" ? "0" : ""))

          return attribute.Get(&value, time) ? value : nil
        }

        public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
        {
          attribute.Set(self, time)
        }
      }

      """
    }

    // the precompiled openusd has collections of its own
    text += "\n#if canImport(Vt)\n"

    text += arrays.map
    { array in
      """
        extension Vt\(array.name)Array: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
        {
          public typealias Element = \(array.element)

          public static func pointer(_ array: Self) -> UnsafePointer<Element>?
          {
            Overlay.cdata(array)
          }

          public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
          {
            Overlay.vtArray(elements, count)
          }
        }

      """
    }
    .joined(separator: "\n")

    text += math.map(conformance).joined()

    // swift would print these with the versioned name of their c++ type
    text += arrays.map(\.name).filter { $0.hasPrefix("Vec") && !$0.hasSuffix("h") || $0.hasPrefix("Matrix") }.map
    { type in
      let count = Int(String(type.first(where: \.isNumber)!))!
      let isMatrix = type.hasPrefix("Matrix")
      let numbers = type == "Matrix4d" || !isMatrix ? "(0 ..< scalarCount).map { simd[$0] }" : "components"

      return """

        public extension Gf\(type)
        {
          var description: String
          {
            Gf.text(\(numbers)\(isMatrix ? ", rows: \(count)" : ""))
          }
        }

      """
    }
    .joined()

    text += written.sorted().map { "\n  extension Gf\($0): @unchecked Sendable {}\n" }.joined()

    return text + "#endif\n"
  }

  /// what makes a math type hashable, printable and codable, and lets it be written as a literal.
  private static func conformance(_ type: String) -> String
  {
    let count = Int(String(type.first(where: \.isNumber) ?? "4"))!
    let scalar = type.hasSuffix("h") ? "Gf.Half" : type.hasSuffix("f") ? "Float" : type.hasSuffix("i") ? "Int32" : "Double"
    let sendable = "  extension Gf\(type): @unchecked Sendable {}\n"

    switch type
    {
      case "Half":
        return "\n" + sendable

      case "TimeCode":
        return """

          extension GfTimeCode: Comparable, Hashable, CustomStringConvertible, Codable, ExpressibleByFloatLiteral, ExpressibleByIntegerLiteral
          {
            public init(floatLiteral time: Double)
            {
              self.init(time)
            }

            public init(integerLiteral time: Int)
            {
              self.init(Double(time))
            }

            public init(from decoder: Decoder) throws
            {
              try self.init(decoder.singleValueContainer().decode(Double.self))
            }

            public func encode(to encoder: Encoder) throws
            {
              var container = encoder.singleValueContainer()
              try container.encode(GetValue())
            }

            public func hash(into hasher: inout Hasher)
            {
              hasher.combine(GetValue())
            }

            public var description: String
            {
              "\\(GetValue())"
            }
          }

        \(sendable)
        """

      case _ where type.hasPrefix("Vec") && scalar != "Gf.Half":
        return """

          extension Gf\(type): SIMD
          {
            public typealias Scalar = \(scalar)
            public typealias SIMDStorage = SIMD\(count)<Scalar>
            public typealias MaskStorage = SIMD\(count)<Scalar>.MaskStorage

            public var scalarCount: Int { \(count) }

            public var simd: SIMD\(count)<Scalar>
            {
              get { SIMD\(count)<Scalar>(\((0 ..< count).map { "self[\($0)]" }.joined(separator: ", "))) }
              set { self = Self(newValue) }
            }

            public init(_ simd: SIMD\(count)<Scalar>)
            {
              self.init(\((0 ..< count).map { "simd[\($0)]" }.joined(separator: ", ")))
            }
          }

        \(sendable)
        """

      case _ where type.hasPrefix("Vec"):
        return components(type, "Float", (0 ..< count).map { "Float(values[\($0)])" }, stored: scalar) + sendable

      case _ where type.hasPrefix("Quat"):
        // the real part is written first and stored last
        return components(type, scalar == "Gf.Half" ? "Float" : scalar,
                          [3, 0, 1, 2].map { scalar == "Gf.Half" ? "Float(values[\($0)])" : "values[\($0)]" }, stored: scalar) + sendable

      default:
        return components(type, "Double", (0 ..< count * count).map { "values[\($0)]" }, stored: scalar) + sendable
    }
  }

  private static func components(_ type: String, _ number: String, _ get: [String], stored: String) -> String
  {
    let make = get.indices.map { stored == number ? "components[\($0)]" : "\(stored)(components[\($0)])" }

    return """

      extension Gf\(type): GfComponents
      {
        public static var componentCount: Int { \(get.count) }

        public var components: [\(number)]
        {
          withUnsafeBytes(of: self)
          { bytes in
            let values = bytes.assumingMemoryBound(to: \(stored).self)

            return [\(get.joined(separator: ", "))]
          }
        }

        public init(components: [\(number)])
        {
          self.init(\(make.joined(separator: ", ")))
        }
      }


    """
  }

  private static func isRole(_ name: String) -> Bool
  {
    ["point", "vector", "normal", "color", "texCoord"].contains { name.hasPrefix($0) }
  }
}
