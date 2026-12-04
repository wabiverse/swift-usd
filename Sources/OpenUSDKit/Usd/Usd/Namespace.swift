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
  /**
   * Properties that share a namespace.
   *
   * Properties and the namespaces among them are looked up apart from each other,
   * a camera has `exposure` as well as `exposure:fStop`. */
  protocol PropertyGroup
  {
    associatedtype Keys
    associatedtype Groups

    var keys: Keys { get }
    var groups: Groups { get }
  }

  /// The properties that are in no namespace, next to the ones that are.
  protocol RootPropertyGroup: PropertyGroup
  {}

  /**
   * # Usd.Namespace
   *
   * Properties of your own, without writing a schema for them.
   *
   * A namespace is named after its type, and everything in it after the member that declares it.
   *
   * ```swift
   * struct Studio: Usd.Namespace
   * {
   *   let approved = Usd.UniformProperty(false)
   *   let film = Film()
   *
   *   struct Film: Usd.Namespace
   *   {
   *     let grain = Usd.Property<Float>(0.1)
   *     let tint = Usd.Property(Gf.Vec3f(1, 1, 1), type: .color3f)
   *   }
   * }
   *
   * extension Usd.Properties
   * {
   *   var studio: Studio { .shared }
   * }
   * ```
   *
   * Every prim and every schema has them from then on, spelled the way they are in the file.
   *
   * ```swift
   * prim.studio.film.grain = 0.5
   * camera.at(24).studio.film.grain = 1
   * mesh.attributes.studio.film.tint.isValid
   * ```
   *
   * Extend ``Usd/Properties/Primvars`` in place of ``Usd/Properties`` for primvars,
   * and give the namespace `primvars:studio` as its ``namespace``. */
  protocol Namespace: PropertyGroup where Keys == Self, Groups == Self
  {
    init()

    /// What comes before the names of the properties, the type's name in lower camel case unless you say otherwise.
    static var namespace: String { get }
  }
}

public extension Usd.Namespace
{
  var keys: Self
  {
    self
  }

  var groups: Self
  {
    self
  }

  static var namespace: String
  {
    let name = String(describing: Self.self)

    return name.prefix(1).lowercased() + name.dropFirst()
  }

  /// The one instance everything reads its names from.
  static var shared: Self
  {
    NamespaceStorage.shared.namespace(Self.self)
  }
}

/// names every property of a namespace the first time it is used, and keeps it.
private final class NamespaceStorage: @unchecked Sendable
{
  static let shared = NamespaceStorage()

  private let lock = NSLock()
  private var namespaces: [ObjectIdentifier: Any] = [:]

  func namespace<N: Usd.Namespace>(_: N.Type) -> N
  {
    lock.lock()
    defer { lock.unlock() }

    if let known = namespaces[ObjectIdentifier(N.self)] as? N { return known }

    let made = N()
    name(made, in: N.namespace)
    namespaces[ObjectIdentifier(N.self)] = made

    return made
  }

  private func name(_ namespace: Any, in prefix: String)
  {
    for child in Mirror(reflecting: namespace).children
    {
      guard let label = child.label else { continue }

      if let key = child.value as? Usd.PropertyKey
      {
        key.name = Tf.Token("\(prefix):\(key.given ?? label)")
      }
      else if child.value is any Usd.Namespace
      {
        name(child.value, in: "\(prefix):\(label)")
      }
    }
  }
}
