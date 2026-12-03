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

#include "USDOverlays/StdStringOverlay.h"

namespace Overlay
{
  PXR_NS::TfToken MakeToken(const char *value)
  {
    return PXR_NS::TfToken(value);
  }

  const PXR_NS::TfType &FindTypeByName(const char *name)
  {
    return PXR_NS::TfType::FindByName(std::string(name));
  }

  PXR_NS::SdfPath MakePath(const char *path)
  {
    return PXR_NS::SdfPath(std::string(path));
  }

  PXR_NS::SdfAssetPath MakeAssetPath(const char *path)
  {
    return PXR_NS::SdfAssetPath(std::string(path));
  }

  PXR_NS::SdfReference MakeReference(const char *assetPath, const PXR_NS::SdfPath &primPath, const PXR_NS::SdfLayerOffset &layerOffset, const PXR_NS::VtDictionary &customData)
  {
    return PXR_NS::SdfReference(std::string(assetPath), primPath, layerOffset, customData);
  }

  void SetDocumentation(const PXR_NS::SdfLayerHandle &layer, const char *doc)
  {
    layer->SetDocumentation(std::string(doc));
  }

  void SetDocumentation(const PXR_NS::UsdPrim &prim, const char *doc)
  {
    prim.SetDocumentation(std::string(doc));
  }

  void SetDocumentation(const PXR_NS::UsdAttribute &attr, const char *doc)
  {
    attr.SetDocumentation(std::string(doc));
  }

  bool SetAttributeString(const PXR_NS::UsdAttribute &attr, const char *value, const PXR_NS::UsdTimeCode &time)
  {
    return attr.Set(std::string(value), time);
  }

  PXR_NS::UsdStageRefPtr CreateNewStage(const char *identifier, PXR_NS::UsdStage::InitialLoadSet load)
  {
    return PXR_NS::UsdStage::CreateNew(std::string(identifier), load);
  }

  PXR_NS::UsdStageRefPtr CreateInMemoryStage(const char *identifier, PXR_NS::UsdStage::InitialLoadSet load)
  {
    return PXR_NS::UsdStage::CreateInMemory(std::string(identifier), load);
  }

  PXR_NS::UsdStageRefPtr OpenStage(const char *filePath, PXR_NS::UsdStage::InitialLoadSet load)
  {
    return PXR_NS::UsdStage::Open(std::string(filePath), load);
  }

  PXR_NS::UsdStageRefPtr OpenStage(const PXR_NS::SdfLayerHandle &rootLayer, PXR_NS::UsdStage::InitialLoadSet load)
  {
    return PXR_NS::UsdStage::Open(rootLayer, load);
  }

  bool AddReference(PXR_NS::UsdReferences references, const char *assetPath, const PXR_NS::SdfPath &primPath, const PXR_NS::SdfLayerOffset &layerOffset, PXR_NS::UsdListPosition position)
  {
    return references.AddReference(std::string(assetPath), primPath, layerOffset, position);
  }

  bool AddReference(PXR_NS::UsdReferences references, const char *assetPath, const PXR_NS::SdfLayerOffset &layerOffset, PXR_NS::UsdListPosition position)
  {
    return references.AddReference(std::string(assetPath), layerOffset, position);
  }

  PXR_NS::UsdAttribute CreateIdAttr(const PXR_NS::UsdShadeShader &shader, const char *defaultValue, bool writeSparsely)
  {
    return shader.CreateIdAttr(PXR_NS::VtValue(PXR_NS::TfToken(defaultValue)), writeSparsely);
  }

  std::vector<std::string> MakeStringVector()
  {
    return std::vector<std::string>();
  }

  std::vector<std::string> PushBackPath(std::vector<std::string> paths, const char *path)
  {
    paths.push_back(std::string(path));
    return paths;
  }

  const char *GetPathText(const PXR_NS::SdfPath &path)
  {
    return path.GetText();
  }

  const char *GetPathNameText(const PXR_NS::SdfPath &path)
  {
    return path.GetName().c_str();
  }

  const char *GetTokenText(const PXR_NS::TfToken &token)
  {
    return token.GetText();
  }

  const char *GetResolvedPathText(const PXR_NS::ArResolvedPath &path)
  {
    return path.GetPathString().c_str();
  }

  const char *ExportStageToString(const PXR_NS::UsdStage &stage, bool addSourceFileComment)
  {
    static thread_local std::string buf;
    stage.ExportToString(&buf, addSourceFileComment);
    return buf.c_str();
  }

  const char *GetTypeName(const PXR_NS::TfType &type)
  {
    return type.GetTypeName().c_str();
  }

  const char *GetCwd()
  {
    static thread_local std::string buf;
    buf = PXR_NS::ArchGetCwd();
    return buf.c_str();
  }

  const char *GetExecutablePath()
  {
    static thread_local std::string buf;
    buf = PXR_NS::ArchGetExecutablePath();
    return buf.c_str();
  }

  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, double value)
  {
    return stage.SetMetadata(key, PXR_NS::VtValue(value));
  }

  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, int value)
  {
    return stage.SetMetadata(key, PXR_NS::VtValue(value));
  }

  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, float value)
  {
    return stage.SetMetadata(key, PXR_NS::VtValue(value));
  }

  bool StageSetMetadata(const PXR_NS::UsdStage &stage, const PXR_NS::TfToken &key, PXR_NS::TfToken value)
  {
    return stage.SetMetadata(key, PXR_NS::VtValue(value));
  }

  PXR_NS::SdfValueTypeName SdfGetValueTypeNameValue(PXR_NS::SdfValueTypeNameType type)
  {
    return PXR_NS::SdfGetValueTypeName(type);
  }
} // namespace Overlay
