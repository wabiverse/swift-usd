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

// generated from the openusd schemas by `swift run ousd schemas`, edits here are lost

#if canImport(UsdProc)
  import Gf
  import Sdf
  import Tf
  import Usd
  import UsdProc
  import Vt
#else
  import OpenUSD
#endif

/* ----- GenerativeProcedural. ----- */

public typealias UsdProcGenerativeProcedural = Pixar.UsdProcGenerativeProcedural

public extension UsdProc
{
  /// Represents an abstract generative procedural prim which delivers its input parameters via
  /// properties (including relationships) within the "primvars:" namespace.
  typealias GenerativeProcedural = UsdProcGenerativeProcedural
}

private enum UsdProcGenerativeProceduralKeys
{
  static let proceduralSystem = Usd.Property<Tf.Token?>("proceduralSystem", .token, nil)
}

extension UsdProc.GenerativeProcedural: UsdGeom.BoundableSchema, Usd.ConcreteSchema
{
  public static let schemaType = Tf.Token("GenerativeProcedural")

  public var prim: Usd.Prim
  {
    GetPrim()
  }
}

public extension Usd.Properties.Keys where Holder == UsdProc.GenerativeProcedural
{
  /// The name or convention of the system responsible for evaluating the procedural. NOTE: A fallback
  /// value for this is typically set via an API schema.
  var proceduralSystem: Usd.Property<Tf.Token?>
  {
    UsdProcGenerativeProceduralKeys.proceduralSystem
  }
}
