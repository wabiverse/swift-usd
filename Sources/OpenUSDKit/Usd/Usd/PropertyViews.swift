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
  import Tf
  import Usd
#else
  import OpenUSD
#endif

public extension Usd
{
  /**
   * # Usd.PropertyHolder
   *
   * A prim, or a schema that looks at one.
   *
   * Every property can be reached in a few ways, all of them spelled the same.
   *
   * ```swift
   * light.inputs.shaping.focus = 2                        // the value
   * light.at(24).inputs.shaping.focus = 4                 // the value at a time
   * light.timeSamples.inputs.shaping.focus = [1: 2, 24: 4] // every sample
   * light.attributes.inputs.shaping.focus                 // the attribute itself
   * light.names.inputs.shaping.focus                      // "inputs:shaping:focus"
   * ``` */
  @dynamicMemberLookup
  protocol PropertyHolder
  {
    /// The prim the properties are on.
    var prim: Usd.Prim { get }

    /// The name that goes into the names of the properties, for a schema that can be applied many times.
    var propertyInstance: Tf.Token? { get }
  }

  /// The properties every holder has at its root, extend it to add a ``Usd/Namespace`` of your own.
  struct Properties<Holder>: RootPropertyGroup
  {
    public struct Keys: Sendable
    {
      init() {}
    }

    init() {}

    public var keys: Keys
    {
      Keys()
    }

    public var groups: Self
    {
      self
    }
  }
}

public extension Usd.PropertyHolder
{
  var propertyInstance: Tf.Token?
  {
    nil
  }

  subscript<V, K>(dynamicMember path: KeyPath<Usd.Properties<Self>.Keys, Usd.TypedAttributeKey<V, K>>) -> V
  {
    get { Usd.Properties<Self>().keys[keyPath: path].read(prim, propertyInstance, at: .Default()) }
    nonmutating set { Usd.Properties<Self>().keys[keyPath: path].write(newValue, prim, propertyInstance, at: .Default()) }
  }

  subscript(dynamicMember path: KeyPath<Usd.Properties<Self>.Keys, Usd.RelationshipKey>) -> [Sdf.Path]
  {
    get { prim.targets(Usd.Properties<Self>().keys[keyPath: path].name(in: propertyInstance)) }
    nonmutating set { prim.setTargets(newValue, Usd.Properties<Self>().keys[keyPath: path].name(in: propertyInstance)) }
  }

  subscript<S>(dynamicMember path: KeyPath<Usd.Properties<Self>.Keys, Usd.InstanceKey<S>>) -> S
  {
    S(prim, Usd.Properties<Self>().keys[keyPath: path].instance)
  }

  @_disfavoredOverload
  subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Usd.Properties<Self>, G>) -> Usd.Values<G>
  {
    Usd.Values<G>(prim: prim, instance: propertyInstance, group: Usd.Properties<Self>().groups[keyPath: path])
  }

  /// The values at a time, rather than the ones that hold for all time.
  func at(_ time: Double) -> Usd.ValuesAtTime<Usd.Properties<Self>>
  {
    at(Usd.TimeCode(time))
  }

  /// The values at a time, rather than the ones that hold for all time.
  @_disfavoredOverload
  func at(_ time: Usd.TimeCode) -> Usd.ValuesAtTime<Usd.Properties<Self>>
  {
    Usd.ValuesAtTime(prim: prim, instance: propertyInstance, group: Usd.Properties<Self>(), time: time)
  }

  /// The time samples of each property, by time.
  var timeSamples: Usd.TimeSamples<Usd.Properties<Self>>
  {
    Usd.TimeSamples(prim: prim, instance: propertyInstance, group: Usd.Properties<Self>())
  }

  /// The attributes behind the values.
  var attributes: Usd.Attributes<Usd.Properties<Self>>
  {
    Usd.Attributes(prim: prim, instance: propertyInstance, group: Usd.Properties<Self>())
  }

  /// The relationships behind the paths.
  var relationships: Usd.Relationships<Usd.Properties<Self>>
  {
    Usd.Relationships(prim: prim, instance: propertyInstance, group: Usd.Properties<Self>())
  }

  /// The full name of each property.
  var names: Usd.Names<Usd.Properties<Self>>
  {
    Usd.Names(instance: propertyInstance, group: Usd.Properties<Self>())
  }

  /// The full name of each property, without a prim to look at.
  static var names: Usd.Names<Usd.Properties<Self>>
  {
    Usd.Names(instance: nil, group: Usd.Properties<Self>())
  }
}

extension Usd.Prim: Usd.PropertyHolder
{
  public var prim: Usd.Prim
  {
    self
  }

  func targets(_ name: Tf.Token) -> [Sdf.Path]
  {
    let relationship = GetRelationship(name)

    return relationship.IsValid() ? relationship.targets : []
  }

  func setTargets(_ targets: [Sdf.Path], _ name: Tf.Token)
  {
    var relationship = GetRelationship(name)

    if !relationship.IsValid()
    {
      if targets.isEmpty { return }

      relationship = CreateRelationship(name, false)
    }

    relationship.targets = targets
  }
}

public extension Usd
{
  /// The values of the properties in a namespace.
  @dynamicMemberLookup
  struct Values<Group: Usd.PropertyGroup>
  {
    let prim: Usd.Prim
    let instance: Tf.Token?
    let group: Group

    public subscript<V, K>(dynamicMember path: KeyPath<Group.Keys, Usd.TypedAttributeKey<V, K>>) -> V
    {
      get { group.keys[keyPath: path].read(prim, instance, at: .Default()) }
      nonmutating set { group.keys[keyPath: path].write(newValue, prim, instance, at: .Default()) }
    }

    public subscript(dynamicMember path: KeyPath<Group.Keys, Usd.RelationshipKey>) -> [Sdf.Path]
    {
      get { prim.targets(group.keys[keyPath: path].name(in: instance)) }
      nonmutating set { prim.setTargets(newValue, group.keys[keyPath: path].name(in: instance)) }
    }

    public subscript<S>(dynamicMember path: KeyPath<Group.Keys, Usd.InstanceKey<S>>) -> S
    {
      S(prim, group.keys[keyPath: path].instance)
    }

    @_disfavoredOverload
    public subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Group.Groups, G>) -> Values<G>
    {
      Values<G>(prim: prim, instance: instance, group: group.groups[keyPath: path])
    }
  }

  /// The values at one time, of the properties in a namespace that can change.
  @dynamicMemberLookup
  struct ValuesAtTime<Group: Usd.PropertyGroup>
  {
    let prim: Usd.Prim
    let instance: Tf.Token?
    let group: Group
    let time: Usd.TimeCode

    public subscript<V>(dynamicMember path: KeyPath<Group.Keys, Usd.Property<V>>) -> V
    {
      get { group.keys[keyPath: path].read(prim, instance, at: time) }
      nonmutating set { group.keys[keyPath: path].write(newValue, prim, instance, at: time) }
    }

    @_disfavoredOverload
    public subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Group.Groups, G>) -> ValuesAtTime<G>
    {
      ValuesAtTime<G>(prim: prim, instance: instance, group: group.groups[keyPath: path], time: time)
    }
  }

  /// The time samples of the properties in a namespace.
  @dynamicMemberLookup
  struct TimeSamples<Group: Usd.PropertyGroup>
  {
    let prim: Usd.Prim
    let instance: Tf.Token?
    let group: Group

    public subscript<V>(dynamicMember path: KeyPath<Group.Keys, Usd.Property<V>>) -> [Double: V]
    {
      get
      {
        let attribute = prim.GetAttribute(group.keys[keyPath: path].name(in: instance))
        var samples: [Double: V] = [:]

        for time in attribute.timeSamples
        {
          samples[time] = V.read(attribute, at: Usd.TimeCode(time))
        }

        return samples
      }
      nonmutating set
      {
        let key = group.keys[keyPath: path]
        let attribute = prim.GetAttribute(key.name(in: instance))

        for time in attribute.timeSamples where newValue[time] == nil
        {
          _ = attribute.ClearAtTime(Usd.TimeCode(time))
        }

        for (time, value) in newValue
        {
          key.write(value, prim, instance, at: Usd.TimeCode(time))
        }
      }
    }

    @_disfavoredOverload
    public subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Group.Groups, G>) -> TimeSamples<G>
    {
      TimeSamples<G>(prim: prim, instance: instance, group: group.groups[keyPath: path])
    }
  }

  /// The attributes in a namespace.
  @dynamicMemberLookup
  struct Attributes<Group: Usd.PropertyGroup>
  {
    let prim: Usd.Prim
    let instance: Tf.Token?
    let group: Group

    public subscript<K: Usd.AttributeKey>(dynamicMember path: KeyPath<Group.Keys, K>) -> Usd.Attribute
    {
      prim.GetAttribute(group.keys[keyPath: path].name(in: instance))
    }

    @_disfavoredOverload
    public subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Group.Groups, G>) -> Attributes<G>
    {
      Attributes<G>(prim: prim, instance: instance, group: group.groups[keyPath: path])
    }
  }

  /// The relationships in a namespace.
  @dynamicMemberLookup
  struct Relationships<Group: Usd.PropertyGroup>
  {
    let prim: Usd.Prim
    let instance: Tf.Token?
    let group: Group

    public subscript(dynamicMember path: KeyPath<Group.Keys, Usd.RelationshipKey>) -> Usd.Relationship
    {
      prim.GetRelationship(group.keys[keyPath: path].name(in: instance))
    }

    @_disfavoredOverload
    public subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Group.Groups, G>) -> Relationships<G>
    {
      Relationships<G>(prim: prim, instance: instance, group: group.groups[keyPath: path])
    }
  }

  /// The names of the properties in a namespace.
  @dynamicMemberLookup
  struct Names<Group: Usd.PropertyGroup>
  {
    let instance: Tf.Token?
    let group: Group

    public subscript<K: Usd.PropertyKey>(dynamicMember path: KeyPath<Group.Keys, K>) -> Tf.Token
    {
      group.keys[keyPath: path].name(in: instance)
    }

    @_disfavoredOverload
    public subscript<G: Usd.PropertyGroup>(dynamicMember path: KeyPath<Group.Groups, G>) -> Names<G>
    {
      Names<G>(instance: instance, group: group.groups[keyPath: path])
    }
  }
}

/// Every attribute there is, `for attribute in prim.attributes`.
extension Usd.Attributes: Sequence where Group: Usd.RootPropertyGroup
{
  public func makeIterator() -> IndexingIterator<[Usd.Attribute]>
  {
    let all = prim.GetAttributes()

    return (0 ..< Int(all.size())).map { all[$0] }.makeIterator()
  }
}

/// Every relationship there is, `for relationship in prim.relationships`.
extension Usd.Relationships: Sequence where Group: Usd.RootPropertyGroup
{
  public func makeIterator() -> IndexingIterator<[Usd.Relationship]>
  {
    let all = prim.GetRelationships()

    return (0 ..< Int(all.size())).map { all[$0] }.makeIterator()
  }
}
