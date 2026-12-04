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

import CxxStdlib
import Foundation
#if canImport(Usd)
  import Sdf
  import Tf
  import Usd
  import Vt
#else
  import OpenUSD
#endif

// out here as swift looks for conformances to it before it has found what is inside of usd
/// A swift type an attribute can hold.
public protocol UsdValue
{
  /// The type an attribute gets in the file when it is made for this value.
  static var valueType: Sdf.ValueTypeNameType { get }

  /// The attribute's value at a time, or nil when there is none.
  static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Self?

  /// Authors the value at a time.
  func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool

  /// Whether writing this clears the attribute, which only nil does.
  var isCleared: Bool { get }
}

public extension Usd
{
  typealias Value = UsdValue

  /**
   * A token that is meant to be one of a few.
   *
   * It is not limited to the ones a schema lists, renderers add their own.
   *
   * ```swift
   * mesh.subdivisionScheme = .none
   * mesh.subdivisionScheme = "myScheme"
   * ``` */
  protocol TokenValue: Usd.Value, Hashable, Sendable, CaseIterable, ExpressibleByStringLiteral, CustomStringConvertible
  {
    var token: Tf.Token { get }

    init(_ token: Tf.Token)
  }
}

public extension Usd.Value
{
  var isCleared: Bool
  {
    false
  }
}

/// nil is an attribute that says nothing, so writing it clears what is authored.
extension Optional: UsdValue where Wrapped: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    Wrapped.valueType
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Wrapped??
  {
    Wrapped.read(attribute, at: time).map { .some($0) }
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    if let self { return self.write(attribute, at: time) }

    return time.IsDefault() ? attribute.Clear() : attribute.ClearAtTime(time)
  }

  public var isCleared: Bool
  {
    self == nil
  }
}

public extension Usd.TokenValue
{
  static var valueType: Sdf.ValueTypeNameType
  {
    .token
  }

  init(_ text: String)
  {
    self.init(Tf.Token(text))
  }

  init(stringLiteral text: String)
  {
    self.init(Tf.Token(text))
  }

  var description: String
  {
    token.string
  }

  static func == (lhs: Self, rhs: Self) -> Bool
  {
    lhs.token == rhs.token
  }

  func hash(into hasher: inout Hasher)
  {
    hasher.combine(token)
  }

  static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Self?
  {
    Tf.Token.read(attribute, at: time).map { Self($0) }
  }

  func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    token.write(attribute, at: time)
  }
}

extension String: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .string
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> String?
  {
    var value = std.string()

    return attribute.Get(&value, time) ? String(cString: value.__c_strUnsafe()) : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    withCString { Overlay.SetAttributeString(attribute, $0, time) }
  }
}

extension Array: UsdValue where Element == String
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .stringArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> [String]?
  {
    var array = Pixar.VtStringArray()

    guard attribute.Get(&array, time) else { return nil }

    return (0 ..< Int(array.size())).map { String(cString: array[$0].__c_strUnsafe()) }
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    var array = Pixar.VtStringArray()

    for text in self
    {
      array.push_back(std.string(text))
    }

    return attribute.Set(array, time)
  }
}

public extension Usd.Attribute
{
  /// The attribute's value as a swift type, or nil when it has none or holds another type.
  func get<V: Usd.Value>(_: V.Type = V.self, at time: Usd.TimeCode = .Default()) -> V?
  {
    V.read(self, at: time)
  }

  /// Authors the attribute's value at a time.
  @discardableResult
  func set<V: Usd.Value>(_ value: V, at time: Usd.TimeCode) -> Bool
  {
    value.write(self, at: time)
  }

  /// Whether the attribute has a value, authored or from its schema.
  var hasValue: Bool
  {
    HasValue()
  }

  /// Whether a value is authored on the attribute.
  var hasAuthoredValue: Bool
  {
    HasAuthoredValue()
  }

  /// Clears every value that is authored at the edit target.
  @discardableResult
  func clear() -> Bool
  {
    Clear()
  }

  /// The times the attribute has samples at.
  var timeSamples: [Double]
  {
    guard isValid else { return [] }

    var times = Overlay.Double_Vector()
    _ = GetTimeSamples(&times)

    return (0 ..< Int(times.size())).map { times[$0] }
  }
}
