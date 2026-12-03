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

#include "OpenUSDKitOverlay/AovRenderBuffer.h"

#if __has_include(<swiftUsd/Wrappers/UsdImagingGLEngineWrapper.h>)

#include <pxr/imaging/hd/renderBuffer.h>

pxr::HgiTextureHandle
OpenUSDKitAovRenderBufferTexture(const Overlay::UsdImagingGLEngineWrapper &engine,
                                 const pxr::TfToken &name)
{
  pxr::HdRenderBuffer *const renderBuffer = engine.GetAovRenderBuffer(name);
  if (!renderBuffer) {
    return {};
  }

  // the multisampled texture holds the samples the id aovs are read from, a
  // render buffer without one hands back its resolved texture
  pxr::VtValue resource = renderBuffer->GetResource(/* multiSampled = */ true);
  if (!resource.IsHolding<pxr::HgiTextureHandle>()) {
    resource = renderBuffer->GetResource(/* multiSampled = */ false);
  }
  if (!resource.IsHolding<pxr::HgiTextureHandle>()) {
    return {};
  }

  return resource.UncheckedGet<pxr::HgiTextureHandle>();
}

#endif
