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
#if canImport(Usd)
  import Sdf
  import Tf
  import Usd
#else
  import OpenUSD
#endif

public extension Usd
{
  /// A property that can change over time.
  enum Varying {}

  /// A property that holds one value for all time.
  enum Uniform {}

  /// What every kind of property has in common.
  class PropertyKey: @unchecked Sendable
  {
    /// The property's full name, like `inputs:shaping:focus`.
    public internal(set) var name: Tf.Token

    /// the text a name is made from while it has no namespace yet.
    let given: String?

    /// whether the name has a place for the name of an instance.
    let isTemplate: Bool

    init(_ name: String?)
    {
      given = name
      self.name = Tf.Token(name ?? "")
      isTemplate = name?.contains("__INSTANCE_NAME__") ?? false
    }

    /// The property's name, with the name a schema is applied under put into it.
    public func name(in instance: Tf.Token?) -> Tf.Token
    {
      guard isTemplate, let instance else { return name }

      return Tf.Token(name.string.replacingOccurrences(of: "__INSTANCE_NAME__", with: instance.string))
    }
  }

  /// An attribute a prim can have.
  class AttributeKey: PropertyKey, @unchecked Sendable
  {
    /// The type the attribute is authored with.
    public let type: Sdf.ValueTypeNameType

    init(_ name: String?, _ type: Sdf.ValueTypeNameType)
    {
      self.type = type
      super.init(name)
    }
  }

  /// An attribute that holds no value, it is only there to be connected.
  final class OpaqueKey: AttributeKey, @unchecked Sendable
  {}

  /// A relationship a prim can have.
  final class RelationshipKey: PropertyKey, @unchecked Sendable
  {
    /// A relationship named after the member that declares it, in a ``Usd/Namespace``.
    public init(name: String? = nil)
    {
      super.init(name)
    }
  }

  /// An attribute a prim can have, with the swift type of its value.
  final class TypedAttributeKey<Value: Usd.Value, Variability>: AttributeKey, @unchecked Sendable
  {
    /// What the attribute reads as while nothing is authored.
    public let fallback: Value

    let isCustom: Bool

    /// what the generated schemas declare.
    init(_ name: String, _ type: Sdf.ValueTypeNameType, _ fallback: Value)
    {
      self.fallback = fallback
      isCustom = false
      super.init(name, type)
    }

    /**
     * An attribute of your own, named after the member that declares it in a ``Usd/Namespace``.
     *
     * - Parameters:
     *   - fallback: What the attribute reads as while nothing is authored.
     *   - name: The name in the file, when swift has to spell it another way.
     *   - type: The type in the file, when the value alone does not say it, like `.color3f`. */
    public init(_ fallback: Value, name: String? = nil, type: Sdf.ValueTypeNameType = Value.valueType)
    {
      self.fallback = fallback
      isCustom = true
      super.init(name, type)
    }

    /// An attribute of your own that is nil while nothing is authored.
    public convenience init<Wrapped>(name: String? = nil, type: Sdf.ValueTypeNameType = Value.valueType) where Value == Wrapped?
    {
      self.init(nil, name: name, type: type)
    }

    func read(_ prim: Usd.Prim, _ instance: Tf.Token?, at time: Usd.TimeCode) -> Value
    {
      let attribute = prim.GetAttribute(name(in: instance))

      guard attribute.isValid else { return fallback }

      return Value.read(attribute, at: time) ?? fallback
    }

    func write(_ value: Value, _ prim: Usd.Prim, _ instance: Tf.Token?, at time: Usd.TimeCode)
    {
      let name = name(in: instance)
      var attribute = prim.GetAttribute(name)

      if !attribute.isValid
      {
        if value.isCleared { return }

        attribute = prim.CreateAttribute(name,
                                         Sdf.getValueType(for: type),
                                         isCustom,
                                         Variability.self == Usd.Uniform.self ? .uniform : .varying)

        // openusd has said why by now
        if !attribute.isValid { return }
      }

      _ = value.write(attribute, at: time)
    }
  }

  /// An attribute that can change over time.
  typealias Property<Value: Usd.Value> = TypedAttributeKey<Value, Usd.Varying>

  /// An attribute that holds one value for all time.
  typealias UniformProperty<Value: Usd.Value> = TypedAttributeKey<Value, Usd.Uniform>

  /// A schema that is always applied to another one, under a name.
  struct InstanceKey<S: Usd.MultipleApplySchema>: Sendable
  {
    let instance: Tf.Token

    init(_ instance: String)
    {
      self.instance = Tf.Token(instance)
    }
  }
}
