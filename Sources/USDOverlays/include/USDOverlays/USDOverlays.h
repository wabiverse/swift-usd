#ifndef __SWIFTUSD_USD_OVERLAYS_H__
#define __SWIFTUSD_USD_OVERLAYS_H__

#include <pxr/pxrns.h>

#include "USDOverlays/FRTProtocols.h"
#include "USDOverlays/HgiGLOverlay.h"
#include "USDOverlays/HgiMetalOverlay.h"
#include "USDOverlays/ReferenceTypeConformances.h"
#include "USDOverlays/StdStringOverlay.h"
#include "USDOverlays/SwiftCxxMacros.h"
#include "USDOverlays/VtArrayOverlay.h"
#include "USDOverlays/XformableOverlay.h"

// the name swift code uses for the namespace openusd declares everything in
// this is c++ as swift cannot find its own alias of a namespace until something else has used it
namespace Pixar = PXR_INTERNAL_NS;

#endif // __SWIFTUSD_USD_OVERLAYS_H__
