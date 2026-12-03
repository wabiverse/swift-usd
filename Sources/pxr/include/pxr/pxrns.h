/* ----------------------------------------------------------------
 * :: :  M  E  T  A  V  E  R  S  E  :                            ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org/license.
 *
 *                                        Copyright (C) 2016 Pixar.
 *         Copyright (C) 2024 Wabi Foundation. All Rights Reserved.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */
#ifndef __PXRNS_H__
#define __PXRNS_H__

/// \file pxr/pxr.h

#define PXR_MAJOR_VERSION 0
#define PXR_MINOR_VERSION 26
#define PXR_PATCH_VERSION 11

#define PXR_VERSION 2611

#define PXR_USE_NAMESPACES 1

#if PXR_USE_NAMESPACES

#  define PXR_NS pxr
#  define PXR_NS_GLOBAL ::PXR_NS

/* ------ swift usd. ------ */

#  define SWIFTUSD_EVOLUTION 0
#  define PXR_INTERNAL_NS pxrInternal_v0_26_11__pxrReserved__

/* ------------------------ */

namespace PXR_INTERNAL_NS { }

// The root level namespace for all source in the USD distribution.
namespace PXR_NS {
using namespace PXR_INTERNAL_NS;
}

#  define PXR_NAMESPACE_OPEN_SCOPE namespace PXR_INTERNAL_NS {
#  define PXR_NAMESPACE_CLOSE_SCOPE }
#  define PXR_NAMESPACE_USING_DIRECTIVE using namespace PXR_NS;

#else

#  define PXR_NS
#  define PXR_NS_GLOBAL
#  define PXR_NAMESPACE_OPEN_SCOPE
#  define PXR_NAMESPACE_CLOSE_SCOPE
#  define PXR_NAMESPACE_USING_DIRECTIVE

#endif  // PXR_USE_NAMESPACES

// the openusd libraries compile with python on wherever it can be embedded, exactly like
// a vanilla build, swift sees the headers with it off since python's types stay private
#ifndef PXR_PYTHON_SUPPORT_ENABLED
#  define PXR_PYTHON_SUPPORT_ENABLED 0
#endif

#if 1
#  define PXR_PREFER_SAFETY_OVER_SPEED 1
#endif

#endif  // __PXRNS_H__
