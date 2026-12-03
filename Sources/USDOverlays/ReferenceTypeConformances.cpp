// This source file is taken from github.com/apple/SwiftUsd
//
// Copyright © 2025 Apple Inc. and the SwiftUsd project authors.
//
// Licensed under the Apache License, Version 2.0 (the "License");
// you may not use this file except in compliance with the License.
// You may obtain a copy of the License at
//
//  https://www.apache.org/licenses/LICENSE-2.0
//
// Unless required by applicable law or agreed to in writing, software
// distributed under the License is distributed on an "AS IS" BASIS,
// WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
// See the License for the specific language governing permissions and
// limitations under the License.
//
// SPDX-License-Identifier: Apache-2.0
//===----------------------------------------------------------------------===//

#include "USDOverlays/ReferenceTypeConformances.h"

void* _Nonnull _address(PXR_NS::TfRefBase* _Nonnull x)
{
  return reinterpret_cast<void*>(x);
}
PXR_NS::TfRefBase * _Nullable _fromRawPointer__ZN3Pixar9TfRefBaseE(void* _Nullable p) {
  return __Overlay::dynamic_cast_raw_to_frt<PXR_NS::TfRefBase>(p);
}

bool __Overlay::operatorEqualsEquals(const PXR_NS::TfRefBase& l,
                                     const PXR_NS::TfRefBase& r)
{
  return &l == &r;
}

bool __Overlay::operatorEqualsEquals(const PXR_NS::TfSimpleRefBase& l,
                                     const PXR_NS::TfSimpleRefBase& r)
{
  return &l == &r;
}

bool __Overlay::operatorEqualsEquals(const PXR_NS::UsdStage& l,
                                     const PXR_NS::UsdStage& r) {
  return &l == &r;
}


void* _Nonnull _address(PXR_NS::TfSimpleRefBase* _Nonnull x) {
    return reinterpret_cast<void*>(x);
}
PXR_NS::TfRefPtr<PXR_NS::TfSimpleRefBase> _asRefPtrType(PXR_NS::TfSimpleRefBase* _Nonnull x) {
    return PXR_NS::TfRefPtr<PXR_NS::TfSimpleRefBase>(x);
}
PXR_NS::TfSimpleRefBase * _Nullable _fromRefPtrType(const PXR_NS::TfRefPtr<PXR_NS::TfSimpleRefBase>& x) {
    if (!x) { return nullptr; }
    PXR_NS::Tf_RetainReleaseHelper::retain(x.operator->());
    return x.operator->();
}
PXR_NS::TfSimpleRefBase * _Nullable _fromConstRefPtrType(const PXR_NS::TfRefPtr<const PXR_NS::TfSimpleRefBase>& x) {
    if (!x) { return nullptr; }
    PXR_NS::TfSimpleRefBase* result = const_cast<PXR_NS::TfSimpleRefBase *>(x.operator->());
    PXR_NS::Tf_RetainReleaseHelper::retain(result);
    return result;
}
PXR_NS::TfSimpleRefBase * _Nullable _fromRawPointer__ZN3Pixar15TfSimpleRefBaseE(void* _Nullable p) {
    return __Overlay::dynamic_cast_raw_to_frt<PXR_NS::TfSimpleRefBase>(p);
}
PXR_NS::TfRefPtr<PXR_NS::TfSimpleRefBase>_nullRefPtr__ZN3Pixar15TfSimpleRefBaseE() {
    return PXR_NS::TfRefPtr<PXR_NS::TfSimpleRefBase>(nullptr);
}
bool _isNonnull(const PXR_NS::TfRefPtr<PXR_NS::TfSimpleRefBase> & p) {
    return (bool)p;
}
bool _isNonnull(const PXR_NS::TfRefPtr<const PXR_NS::TfSimpleRefBase> & p) {
    return (bool)p;
}


void* _Nonnull _address(PXR_NS::UsdStage* _Nonnull x) {
  return reinterpret_cast<void*>(x);
}
PXR_NS::TfRefPtr<PXR_NS::UsdStage> _asRefPtrType(PXR_NS::UsdStage* _Nonnull x) {
  return PXR_NS::TfRefPtr<PXR_NS::UsdStage>(x);
}
PXR_NS::UsdStage * _Nullable _fromRefPtrType(const PXR_NS::TfRefPtr<PXR_NS::UsdStage>& x)
{
  if (!x) { return nullptr; }
  PXR_NS::Tf_RetainReleaseHelper::retain(x.operator->());
  return x.operator->();
}
PXR_NS::UsdStage * _Nullable _fromConstRefPtrType(const PXR_NS::TfRefPtr<const PXR_NS::UsdStage>& x)
{
  if (!x) { return nullptr; }
  PXR_NS::UsdStage* result = const_cast<PXR_NS::UsdStage *>(x.operator->());
  PXR_NS::Tf_RetainReleaseHelper::retain(result);
  return result;
}
PXR_NS::UsdStage * _Nullable _fromRawPointer__ZN3Pixar8UsdStageE(void* _Nullable p) {
  return __Overlay::dynamic_cast_raw_to_frt<PXR_NS::UsdStage>(p);
}
PXR_NS::TfRefPtr<PXR_NS::UsdStage>_nullRefPtr__ZN3Pixar8UsdStageE()
{
  return PXR_NS::TfRefPtr<PXR_NS::UsdStage>(nullptr);
}
bool _isNonnull(const PXR_NS::TfRefPtr<PXR_NS::UsdStage> & p)
{
  return (bool)p;
}
bool _isNonnull(const PXR_NS::TfRefPtr<const PXR_NS::UsdStage> & p)
{
  return (bool)p;
}
PXR_NS::TfWeakPtr<PXR_NS::UsdStage> _asWeakPtrType(PXR_NS::UsdStage* _Nonnull x) {
  return PXR_NS::TfWeakPtr<PXR_NS::UsdStage>(x);
}
PXR_NS::UsdStage * _Nullable _fromWeakPtrType(const PXR_NS::TfWeakPtr<PXR_NS::UsdStage>& x) {
  return _fromRefPtrType(PXR_NS::TfRefPtr<PXR_NS::UsdStage>(x));
}
PXR_NS::UsdStage * _Nullable _fromConstWeakPtrType(const PXR_NS::TfWeakPtr<const PXR_NS::UsdStage> & x) {
  if (!x) { return nullptr; }
  PXR_NS::UsdStage * result = const_cast<PXR_NS::UsdStage *>(x.operator->());
  PXR_NS::Tf_RetainReleaseHelper::retain(result);
  return result;
}
PXR_NS::TfAnyWeakPtr _asAnyWeakPtr(const PXR_NS::TfWeakPtr<PXR_NS::UsdStage>& x) {
  return PXR_NS::TfAnyWeakPtr(x);
}
PXR_NS::TfWeakPtr<PXR_NS::UsdStage>_fromAnyWeakPtr__ZN3Pixar8UsdStageE(const PXR_NS::TfAnyWeakPtr& x) {
  if (!x) { return PXR_NS::TfWeakPtr<PXR_NS::UsdStage>(nullptr); }
  PXR_NS::UsdStage* rawPtr = static_cast<PXR_NS::UsdStage*>(const_cast<PXR_NS::TfWeakBase*>(x.GetWeakBase()));
  return PXR_NS::TfWeakPtr<PXR_NS::UsdStage>(rawPtr);
}
PXR_NS::TfWeakPtr<PXR_NS::UsdStage>_nullWeakPtr__ZN3Pixar8UsdStageE()
{
  return PXR_NS::TfWeakPtr<PXR_NS::UsdStage>(nullptr);
}
bool _isNonnull(const PXR_NS::TfWeakPtr<PXR_NS::UsdStage> & p) {
  return (bool)p;
}
bool _isNonnull(const PXR_NS::TfWeakPtr<const PXR_NS::UsdStage> & p) {
  return (bool)p;
}
