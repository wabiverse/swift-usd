/* ----------------------------------------------------------------
 * :: :  O  P  E  N  U  S  D  :                                  ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org/license.
 *
 *                   Copyright (C) 2016 Pixar. All Rights Reserved.
 *                              Copyright (C) 2024 Wabi Foundation.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

#ifndef SWIFTUSD_SWIFTOVERLAY_STD_STRING_OVERLAY_H
#define SWIFTUSD_SWIFTOVERLAY_STD_STRING_OVERLAY_H

#include "Ar/resolvedPath.h"
#include "Arch/systemInfo.h"
#include "Gf/half.h"
#include "Plug/registry.h"
#include "Sdf/assetPath.h"
#include "Sdf/layer.h"
#include "Sdf/layerOffset.h"
#include "Sdf/path.h"
#include "Sdf/reference.h"
#include "Tf/token.h"
#include "Tf/type.h"
#include "Usd/attribute.h"
#include "Usd/common.h"
#include "Usd/object.h"
#include "Usd/prim.h"
#include "Usd/references.h"
#include "Usd/relationship.h"
#include "Usd/stage.h"
#include "Usd/timeCode.h"
#include "UsdShade/shader.h"
#include "Vt/dictionary.h"
#include "Vt/value.h"
#include "pxr/pxrns.h"

/// On Linux/Swift 6.2.1, every `CxxStdlib` overlay initializer for `std::string`
/// (`init(_ string: String)` and `init(_ cString: UnsafePointer<CChar>?)`) triggers
/// a `*** DESERIALIZATION FAILURE ***` while resolving `std::allocator<CChar>`
/// across module boundaries.
///
/// To avoid Swift ever constructing a `std::string` itself, every API that needs
/// one is wrapped here: Swift passes a raw `const char *` (via `withCString`) and
/// the `std::string` is constructed entirely on the C++ side.
namespace Overlay
{
  PXR_NS::TfToken MakeToken(const char *value);

  const PXR_NS::TfType &FindTypeByName(const char *name);

  PXR_NS::SdfPath MakePath(const char *path);
  PXR_NS::SdfAssetPath MakeAssetPath(const char *path);
  PXR_NS::SdfReference MakeReference(const char *assetPath, const PXR_NS::SdfPath &primPath, const PXR_NS::SdfLayerOffset &layerOffset, const PXR_NS::VtDictionary &customData);

  void SetDocumentation(const PXR_NS::SdfLayerHandle &layer, const char *doc);
  void SetDocumentation(const PXR_NS::UsdPrim &prim, const char *doc);
  void SetDocumentation(const PXR_NS::UsdAttribute &attr, const char *doc);

  bool SetAttributeString(const PXR_NS::UsdAttribute &attr, const char *value, const PXR_NS::UsdTimeCode &time);

  PXR_NS::UsdStageRefPtr CreateNewStage(const char *identifier, PXR_NS::UsdStage::InitialLoadSet load);
  PXR_NS::UsdStageRefPtr CreateInMemoryStage(const char *identifier, PXR_NS::UsdStage::InitialLoadSet load);
  PXR_NS::UsdStageRefPtr OpenStage(const char *filePath, PXR_NS::UsdStage::InitialLoadSet load);
  PXR_NS::UsdStageRefPtr OpenStage(const PXR_NS::SdfLayerHandle &rootLayer, PXR_NS::UsdStage::InitialLoadSet load);

  bool AddReference(PXR_NS::UsdReferences references, const char *assetPath, const PXR_NS::SdfPath &primPath, const PXR_NS::SdfLayerOffset &layerOffset, PXR_NS::UsdListPosition position);
  bool AddReference(PXR_NS::UsdReferences references, const char *assetPath, const PXR_NS::SdfLayerOffset &layerOffset, PXR_NS::UsdListPosition position);

  PXR_NS::UsdAttribute CreateIdAttr(const PXR_NS::UsdShadeShader &shader, const char *defaultValue, bool writeSparsely);
    
  typedef std::vector<std::string> String_Vector;
  typedef std::vector<double> Double_Vector;

  /// swift does not see the operator that turns a half into a float.
  inline float GetFloat(const PXR_NS::GfHalf &value) { return value; }

  /// the same comparison and hash openusd uses, neither one throws when the stage is gone.
  inline bool IsSame(const PXR_NS::UsdPrim &a, const PXR_NS::UsdPrim &b) { return a == b; }
  inline size_t GetHash(const PXR_NS::UsdPrim &object) { return hash_value(object); }
  inline bool IsSame(const PXR_NS::UsdAttribute &a, const PXR_NS::UsdAttribute &b) { return a == b; }
  inline size_t GetHash(const PXR_NS::UsdAttribute &object) { return hash_value(object); }
  inline bool IsSame(const PXR_NS::UsdRelationship &a, const PXR_NS::UsdRelationship &b) { return a == b; }
  inline size_t GetHash(const PXR_NS::UsdRelationship &object) { return hash_value(object); }

  std::vector<std::string> MakeStringVector();
  std::vector<std::string> PushBackPath(std::vector<std::string> paths, const char *path);

  // (TODO:@furbytm) move these into own overlay header at some point...
  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, double value);
  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, int value);
  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, float value);
  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, PXR_NS::TfToken value);
  PXR_NS::SdfValueTypeName SdfGetValueTypeNameValue(PXR_NS::SdfValueTypeNameType type);
  inline bool SdfValueTypeNameEqual(const PXR_NS::SdfValueTypeName& lhs, const PXR_NS::SdfValueTypeName& rhs)
  {
    return lhs == rhs;
  }


  /// The reverse direction (`std::string` -> Swift `String`) is just as broken
  /// as the forward direction: `String.init(_ cxxString: std.string)` triggers
  /// the same deserialization failure. So every `std::string` returning getter
  /// is wrapped here too, exposing it as a `const char *` that Swift converts
  /// via `String(cString:)` (a plain Swift API, not `CxxStdlib`).
  const char *GetPathText(const PXR_NS::SdfPath &path);
  const char *GetPathNameText(const PXR_NS::SdfPath &path);
  inline const char *GetAssetPathText(const PXR_NS::SdfAssetPath &path) { return path.GetAssetPath().c_str(); }
  inline const char *GetAssetPathResolvedText(const PXR_NS::SdfAssetPath &path) { return path.GetResolvedPath().c_str(); }
  const char *GetTokenText(const PXR_NS::TfToken &token);
  const char *GetResolvedPathText(const PXR_NS::ArResolvedPath &path);
  const char *ExportStageToString(const PXR_NS::UsdStage &stage, bool addSourceFileComment);
  const char *GetTypeName(const PXR_NS::TfType &type);
  const char *GetCwd();
  const char *GetExecutablePath();
} // namespace Overlay

#endif // SWIFTUSD_SWIFTOVERLAY_STD_STRING_OVERLAY_H
