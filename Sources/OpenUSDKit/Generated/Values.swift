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

#if canImport(Usd)
  import Gf
  import Sdf
  import Tf
  import Usd
  import Vt
#else
  import OpenUSD
#endif

public typealias GfHalf = Pixar.GfHalf
public typealias GfTimeCode = Pixar.GfTimeCode
public typealias GfVec2i = Pixar.GfVec2i
public typealias GfVec4i = Pixar.GfVec4i
public typealias GfVec2h = Pixar.GfVec2h
public typealias GfVec3h = Pixar.GfVec3h
public typealias GfVec4h = Pixar.GfVec4h
public typealias GfVec4f = Pixar.GfVec4f
public typealias GfQuath = Pixar.GfQuath
public typealias GfQuatf = Pixar.GfQuatf
public typealias GfQuatd = Pixar.GfQuatd
public typealias GfMatrix2d = Pixar.GfMatrix2d
public typealias GfMatrix3d = Pixar.GfMatrix3d

public extension Gf
{
  typealias Half = GfHalf
  typealias TimeCode = GfTimeCode
  typealias Vec2i = GfVec2i
  typealias Vec4i = GfVec4i
  typealias Vec2h = GfVec2h
  typealias Vec3h = GfVec3h
  typealias Vec4h = GfVec4h
  typealias Vec4f = GfVec4f
  typealias Quath = GfQuath
  typealias Quatf = GfQuatf
  typealias Quatd = GfQuatd
  typealias Matrix2d = GfMatrix2d
  typealias Matrix3d = GfMatrix3d
}

public typealias VtBoolArray = Pixar.VtBoolArray
public typealias VtUCharArray = Pixar.VtUCharArray
public typealias VtIntArray = Pixar.VtIntArray
public typealias VtUIntArray = Pixar.VtUIntArray
public typealias VtInt64Array = Pixar.VtInt64Array
public typealias VtUInt64Array = Pixar.VtUInt64Array
public typealias VtHalfArray = Pixar.VtHalfArray
public typealias VtFloatArray = Pixar.VtFloatArray
public typealias VtDoubleArray = Pixar.VtDoubleArray
public typealias VtTimeCodeArray = Pixar.VtTimeCodeArray
public typealias VtTokenArray = Pixar.VtTokenArray
public typealias VtVec2iArray = Pixar.VtVec2iArray
public typealias VtVec3iArray = Pixar.VtVec3iArray
public typealias VtVec4iArray = Pixar.VtVec4iArray
public typealias VtVec2hArray = Pixar.VtVec2hArray
public typealias VtVec3hArray = Pixar.VtVec3hArray
public typealias VtVec4hArray = Pixar.VtVec4hArray
public typealias VtVec2fArray = Pixar.VtVec2fArray
public typealias VtVec3fArray = Pixar.VtVec3fArray
public typealias VtVec4fArray = Pixar.VtVec4fArray
public typealias VtVec2dArray = Pixar.VtVec2dArray
public typealias VtVec3dArray = Pixar.VtVec3dArray
public typealias VtVec4dArray = Pixar.VtVec4dArray
public typealias VtQuathArray = Pixar.VtQuathArray
public typealias VtQuatfArray = Pixar.VtQuatfArray
public typealias VtQuatdArray = Pixar.VtQuatdArray
public typealias VtMatrix2dArray = Pixar.VtMatrix2dArray
public typealias VtMatrix3dArray = Pixar.VtMatrix3dArray
public typealias VtMatrix4dArray = Pixar.VtMatrix4dArray

public extension Vt
{
  typealias BoolArray = VtBoolArray
  typealias UCharArray = VtUCharArray
  typealias IntArray = VtIntArray
  typealias UIntArray = VtUIntArray
  typealias Int64Array = VtInt64Array
  typealias UInt64Array = VtUInt64Array
  typealias HalfArray = VtHalfArray
  typealias FloatArray = VtFloatArray
  typealias DoubleArray = VtDoubleArray
  typealias TimeCodeArray = VtTimeCodeArray
  typealias TokenArray = VtTokenArray
  typealias Vec2iArray = VtVec2iArray
  typealias Vec3iArray = VtVec3iArray
  typealias Vec4iArray = VtVec4iArray
  typealias Vec2hArray = VtVec2hArray
  typealias Vec3hArray = VtVec3hArray
  typealias Vec4hArray = VtVec4hArray
  typealias Vec2fArray = VtVec2fArray
  typealias Vec3fArray = VtVec3fArray
  typealias Vec4fArray = VtVec4fArray
  typealias Vec2dArray = VtVec2dArray
  typealias Vec3dArray = VtVec3dArray
  typealias Vec4dArray = VtVec4dArray
  typealias QuathArray = VtQuathArray
  typealias QuatfArray = VtQuatfArray
  typealias QuatdArray = VtQuatdArray
  typealias Matrix2dArray = VtMatrix2dArray
  typealias Matrix3dArray = VtMatrix3dArray
  typealias Matrix4dArray = VtMatrix4dArray
}

public typealias SdfPathExpression = Pixar.SdfPathExpression

public extension Sdf
{
  typealias PathExpression = SdfPathExpression
}

extension Bool: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .bool
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool?
  {
    var value = Bool()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension UInt8: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .uChar
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> UInt8?
  {
    var value = UInt8()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension Int32: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Int32?
  {
    var value = Int32()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension UInt32: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .uInt
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> UInt32?
  {
    var value = UInt32()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension Int64: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int64
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Int64?
  {
    #if (os(Linux) || os(Android)) && _pointerBitWidth(_64)
      var value = Int()

      return attribute.Get(&value, time) ? Int64(value) : nil
    #else
      var value = Int64()

      return attribute.Get(&value, time) ? value : nil
    #endif
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    #if (os(Linux) || os(Android)) && _pointerBitWidth(_64)
      attribute.Set(Int(self), time)
    #else
      attribute.Set(self, time)
    #endif
  }
}

extension UInt64: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .uInt64
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> UInt64?
  {
    #if (os(Linux) || os(Android)) && _pointerBitWidth(_64)
      var value = UInt()

      return attribute.Get(&value, time) ? UInt64(value) : nil
    #else
      var value = UInt64()

      return attribute.Get(&value, time) ? value : nil
    #endif
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    #if (os(Linux) || os(Android)) && _pointerBitWidth(_64)
      attribute.Set(UInt(self), time)
    #else
      attribute.Set(self, time)
    #endif
  }
}

extension GfHalf: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Half?
  {
    var value = Gf.Half()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension Float: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Float?
  {
    var value = Float()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension Double: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Double?
  {
    var value = Double()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfTimeCode: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .timeCode
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.TimeCode?
  {
    var value = Gf.TimeCode(0)

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension TfToken: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .token
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Tf.Token?
  {
    var value = Tf.Token()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec2i: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int2
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec2i?
  {
    var value = Gf.Vec2i()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec3i: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int3
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec3i?
  {
    var value = Gf.Vec3i()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec4i: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int4
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec4i?
  {
    var value = Gf.Vec4i()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec2h: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half2
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec2h?
  {
    var value = Gf.Vec2h()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec3h: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half3
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec3h?
  {
    var value = Gf.Vec3h()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec4h: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half4
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec4h?
  {
    var value = Gf.Vec4h()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec2f: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float2
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec2f?
  {
    var value = Gf.Vec2f()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec3f: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float3
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec3f?
  {
    var value = Gf.Vec3f()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec4f: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float4
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec4f?
  {
    var value = Gf.Vec4f()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec2d: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double2
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec2d?
  {
    var value = Gf.Vec2d()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec3d: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double3
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec3d?
  {
    var value = Gf.Vec3d()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfVec4d: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double4
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Vec4d?
  {
    var value = Gf.Vec4d()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfQuath: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .quath
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Quath?
  {
    var value = Gf.Quath()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfQuatf: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .quatf
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Quatf?
  {
    var value = Gf.Quatf()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfQuatd: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .quatd
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Quatd?
  {
    var value = Gf.Quatd()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfMatrix2d: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .matrix2d
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Matrix2d?
  {
    var value = Gf.Matrix2d()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfMatrix3d: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .matrix3d
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Matrix3d?
  {
    var value = Gf.Matrix3d()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension GfMatrix4d: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .matrix4d
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Gf.Matrix4d?
  {
    var value = Gf.Matrix4d()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension SdfAssetPath: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .asset
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Sdf.AssetPath?
  {
    var value = Sdf.AssetPath()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension SdfPathExpression: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .pathExpression
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Sdf.PathExpression?
  {
    var value = Sdf.PathExpression()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtBoolArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .boolArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.BoolArray?
  {
    var value = Vt.BoolArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtUCharArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .uCharArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.UCharArray?
  {
    var value = Vt.UCharArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtIntArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .intArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.IntArray?
  {
    var value = Vt.IntArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtUIntArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .uIntArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.UIntArray?
  {
    var value = Vt.UIntArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtInt64Array: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int64Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Int64Array?
  {
    var value = Vt.Int64Array()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtUInt64Array: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .uInt64Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.UInt64Array?
  {
    var value = Vt.UInt64Array()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtHalfArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .halfArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.HalfArray?
  {
    var value = Vt.HalfArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtFloatArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .floatArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.FloatArray?
  {
    var value = Vt.FloatArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtDoubleArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .doubleArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.DoubleArray?
  {
    var value = Vt.DoubleArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtTimeCodeArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .timeCodeArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.TimeCodeArray?
  {
    var value = Vt.TimeCodeArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtTokenArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .tokenArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.TokenArray?
  {
    var value = Vt.TokenArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec2iArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int2Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec2iArray?
  {
    var value = Vt.Vec2iArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec3iArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int3Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec3iArray?
  {
    var value = Vt.Vec3iArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec4iArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .int4Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec4iArray?
  {
    var value = Vt.Vec4iArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec2hArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half2Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec2hArray?
  {
    var value = Vt.Vec2hArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec3hArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half3Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec3hArray?
  {
    var value = Vt.Vec3hArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec4hArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .half4Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec4hArray?
  {
    var value = Vt.Vec4hArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec2fArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float2Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec2fArray?
  {
    var value = Vt.Vec2fArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec3fArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float3Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec3fArray?
  {
    var value = Vt.Vec3fArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec4fArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .float4Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec4fArray?
  {
    var value = Vt.Vec4fArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec2dArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double2Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec2dArray?
  {
    var value = Vt.Vec2dArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec3dArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double3Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec3dArray?
  {
    var value = Vt.Vec3dArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtVec4dArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .double4Array
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Vec4dArray?
  {
    var value = Vt.Vec4dArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtQuathArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .quathArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.QuathArray?
  {
    var value = Vt.QuathArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtQuatfArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .quatfArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.QuatfArray?
  {
    var value = Vt.QuatfArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtQuatdArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .quatdArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.QuatdArray?
  {
    var value = Vt.QuatdArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtMatrix2dArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .matrix2dArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Matrix2dArray?
  {
    var value = Vt.Matrix2dArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtMatrix3dArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .matrix3dArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Matrix3dArray?
  {
    var value = Vt.Matrix3dArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

extension VtMatrix4dArray: UsdValue
{
  public static var valueType: Sdf.ValueTypeNameType
  {
    .matrix4dArray
  }

  public static func read(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Vt.Matrix4dArray?
  {
    var value = Vt.Matrix4dArray()

    return attribute.Get(&value, time) ? value : nil
  }

  public func write(_ attribute: Usd.Attribute, at time: Usd.TimeCode) -> Bool
  {
    attribute.Set(self, time)
  }
}

#if canImport(Vt)
  extension VtBoolArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Bool

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtUCharArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = UInt8

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtIntArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Int32

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtUIntArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = UInt32

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtInt64Array: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Int64

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtUInt64Array: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = UInt64

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtHalfArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Half

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtFloatArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Float

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtDoubleArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Double

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtTimeCodeArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.TimeCode

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtTokenArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Tf.Token

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec2iArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec2i

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec3iArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec3i

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec4iArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec4i

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec2hArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec2h

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec3hArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec3h

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec4hArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec4h

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec2fArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec2f

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec3fArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec3f

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec4fArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec4f

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec2dArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec2d

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec3dArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec3d

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtVec4dArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Vec4d

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtQuathArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Quath

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtQuatfArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Quatf

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtQuatdArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Quatd

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtMatrix2dArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Matrix2d

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtMatrix3dArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Matrix3d

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension VtMatrix4dArray: Vt.ArrayValue, Hashable, CustomStringConvertible, @unchecked Sendable
  {
    public typealias Element = Gf.Matrix4d

    public static func pointer(_ array: Self) -> UnsafePointer<Element>?
    {
      Overlay.cdata(array)
    }

    public static func copy(_ elements: UnsafePointer<Element>?, _ count: Int) -> Self
    {
      Overlay.vtArray(elements, count)
    }
  }

  extension GfHalf: @unchecked Sendable {}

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
      "\(GetValue())"
    }
  }

  extension GfTimeCode: @unchecked Sendable {}

  extension GfVec2i: SIMD
  {
    public typealias Scalar = Int32
    public typealias SIMDStorage = SIMD2<Scalar>
    public typealias MaskStorage = SIMD2<Scalar>.MaskStorage

    public var scalarCount: Int { 2 }

    public var simd: SIMD2<Scalar>
    {
      get { SIMD2<Scalar>(self[0], self[1]) }
      set { self = Self(newValue) }
    }

    public init(_ simd: SIMD2<Scalar>)
    {
      self.init(simd[0], simd[1])
    }
  }

  extension GfVec2i: @unchecked Sendable {}

  extension GfVec4i: SIMD
  {
    public typealias Scalar = Int32
    public typealias SIMDStorage = SIMD4<Scalar>
    public typealias MaskStorage = SIMD4<Scalar>.MaskStorage

    public var scalarCount: Int { 4 }

    public var simd: SIMD4<Scalar>
    {
      get { SIMD4<Scalar>(self[0], self[1], self[2], self[3]) }
      set { self = Self(newValue) }
    }

    public init(_ simd: SIMD4<Scalar>)
    {
      self.init(simd[0], simd[1], simd[2], simd[3])
    }
  }

  extension GfVec4i: @unchecked Sendable {}

  extension GfVec2h: GfComponents
  {
    public static var componentCount: Int { 2 }

    public var components: [Float]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Gf.Half.self)

        return [Float(values[0]), Float(values[1])]
      }
    }

    public init(components: [Float])
    {
      self.init(Gf.Half(components[0]), Gf.Half(components[1]))
    }
  }

  extension GfVec2h: @unchecked Sendable {}

  extension GfVec3h: GfComponents
  {
    public static var componentCount: Int { 3 }

    public var components: [Float]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Gf.Half.self)

        return [Float(values[0]), Float(values[1]), Float(values[2])]
      }
    }

    public init(components: [Float])
    {
      self.init(Gf.Half(components[0]), Gf.Half(components[1]), Gf.Half(components[2]))
    }
  }

  extension GfVec3h: @unchecked Sendable {}

  extension GfVec4h: GfComponents
  {
    public static var componentCount: Int { 4 }

    public var components: [Float]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Gf.Half.self)

        return [Float(values[0]), Float(values[1]), Float(values[2]), Float(values[3])]
      }
    }

    public init(components: [Float])
    {
      self.init(Gf.Half(components[0]), Gf.Half(components[1]), Gf.Half(components[2]), Gf.Half(components[3]))
    }
  }

  extension GfVec4h: @unchecked Sendable {}

  extension GfVec4f: SIMD
  {
    public typealias Scalar = Float
    public typealias SIMDStorage = SIMD4<Scalar>
    public typealias MaskStorage = SIMD4<Scalar>.MaskStorage

    public var scalarCount: Int { 4 }

    public var simd: SIMD4<Scalar>
    {
      get { SIMD4<Scalar>(self[0], self[1], self[2], self[3]) }
      set { self = Self(newValue) }
    }

    public init(_ simd: SIMD4<Scalar>)
    {
      self.init(simd[0], simd[1], simd[2], simd[3])
    }
  }

  extension GfVec4f: @unchecked Sendable {}

  extension GfQuath: GfComponents
  {
    public static var componentCount: Int { 4 }

    public var components: [Float]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Gf.Half.self)

        return [Float(values[3]), Float(values[0]), Float(values[1]), Float(values[2])]
      }
    }

    public init(components: [Float])
    {
      self.init(Gf.Half(components[0]), Gf.Half(components[1]), Gf.Half(components[2]), Gf.Half(components[3]))
    }
  }

  extension GfQuath: @unchecked Sendable {}

  extension GfQuatf: GfComponents
  {
    public static var componentCount: Int { 4 }

    public var components: [Float]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Float.self)

        return [values[3], values[0], values[1], values[2]]
      }
    }

    public init(components: [Float])
    {
      self.init(components[0], components[1], components[2], components[3])
    }
  }

  extension GfQuatf: @unchecked Sendable {}

  extension GfQuatd: GfComponents
  {
    public static var componentCount: Int { 4 }

    public var components: [Double]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Double.self)

        return [values[3], values[0], values[1], values[2]]
      }
    }

    public init(components: [Double])
    {
      self.init(components[0], components[1], components[2], components[3])
    }
  }

  extension GfQuatd: @unchecked Sendable {}

  extension GfMatrix2d: GfComponents
  {
    public static var componentCount: Int { 4 }

    public var components: [Double]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Double.self)

        return [values[0], values[1], values[2], values[3]]
      }
    }

    public init(components: [Double])
    {
      self.init(components[0], components[1], components[2], components[3])
    }
  }

  extension GfMatrix2d: @unchecked Sendable {}

  extension GfMatrix3d: GfComponents
  {
    public static var componentCount: Int { 9 }

    public var components: [Double]
    {
      withUnsafeBytes(of: self)
      { bytes in
        let values = bytes.assumingMemoryBound(to: Double.self)

        return [values[0], values[1], values[2], values[3], values[4], values[5], values[6], values[7], values[8]]
      }
    }

    public init(components: [Double])
    {
      self.init(components[0], components[1], components[2], components[3], components[4], components[5], components[6], components[7], components[8])
    }
  }

  extension GfMatrix3d: @unchecked Sendable {}

  public extension GfVec2i
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec3i
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec4i
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec2f
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec3f
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec4f
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec2d
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec3d
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfVec4d
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] })
    }
  }

  public extension GfMatrix2d
  {
    var description: String
    {
      Gf.text(components, rows: 2)
    }
  }

  public extension GfMatrix3d
  {
    var description: String
    {
      Gf.text(components, rows: 3)
    }
  }

  public extension GfMatrix4d
  {
    var description: String
    {
      Gf.text((0 ..< scalarCount).map { simd[$0] }, rows: 4)
    }
  }

  extension GfMatrix4d: @unchecked Sendable {}

  extension GfVec2d: @unchecked Sendable {}

  extension GfVec2f: @unchecked Sendable {}

  extension GfVec3d: @unchecked Sendable {}

  extension GfVec3f: @unchecked Sendable {}

  extension GfVec3i: @unchecked Sendable {}

  extension GfVec4d: @unchecked Sendable {}
#endif
