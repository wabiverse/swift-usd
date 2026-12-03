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

#ifndef OPENUSDKIT_OVERLAY_AOV_RENDER_BUFFER_H
#define OPENUSDKIT_OVERLAY_AOV_RENDER_BUFFER_H

// apple/SwiftUsd hands the imaging engine to swift as a value wrapper, and swift
// cannot reach the HgiTextureHandle a render buffer's VtValue holds, so it is
// unwrapped here, swift-usd's own openusd exposes it on the engine instead
#if __has_include(<swiftUsd/Wrappers/UsdImagingGLEngineWrapper.h>)

#include <swiftUsd/Wrappers/UsdImagingGLEngineWrapper.h>
#include <pxr/imaging/hgi/texture.h>

/// the texture behind the engine's `name` aov render buffer, the multisampled
/// one when it has one, empty when hydra renders no such aov.
pxr::HgiTextureHandle OpenUSDKitAovRenderBufferTexture(const Overlay::UsdImagingGLEngineWrapper &engine,
                                                       const pxr::TfToken &name);

#endif

#endif // OPENUSDKIT_OVERLAY_AOV_RENDER_BUFFER_H
