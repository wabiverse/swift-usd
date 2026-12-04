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

// the name swift code uses for the namespace openusd declares everything in
// this is c++ as swift cannot find its own alias of a namespace until something else has used it
namespace Pixar = PXR_INTERNAL_NS;

// swift only finds what its own enums alias once something has used the c++ namespace
// these share the names of the enums in openusdkit so looking one up uses the namespace first
// the enum always wins the name and nothing else sees these
#ifdef __swift__
namespace Ar = PXR_INTERNAL_NS;
namespace Arch = PXR_INTERNAL_NS;
namespace CameraUtil = PXR_INTERNAL_NS;
namespace Exec = PXR_INTERNAL_NS;
namespace ExecGeom = PXR_INTERNAL_NS;
namespace ExecIr = PXR_INTERNAL_NS;
namespace ExecUsd = PXR_INTERNAL_NS;
namespace Garch = PXR_INTERNAL_NS;
namespace GeomUtil = PXR_INTERNAL_NS;
namespace Gf = PXR_INTERNAL_NS;
namespace Glf = PXR_INTERNAL_NS;
namespace Hd = PXR_INTERNAL_NS;
namespace Hdx = PXR_INTERNAL_NS;
namespace Hf = PXR_INTERNAL_NS;
namespace Hgi = PXR_INTERNAL_NS;
namespace HgiGL = PXR_INTERNAL_NS;
namespace HgiInterop = PXR_INTERNAL_NS;
namespace Hio = PXR_INTERNAL_NS;
namespace Js = PXR_INTERNAL_NS;
namespace Kind = PXR_INTERNAL_NS;
namespace Pcp = PXR_INTERNAL_NS;
namespace Plug = PXR_INTERNAL_NS;
namespace PxOsd = PXR_INTERNAL_NS;
namespace Sdf = PXR_INTERNAL_NS;
namespace Sdr = PXR_INTERNAL_NS;
namespace Tf = PXR_INTERNAL_NS;
namespace Trace = PXR_INTERNAL_NS;
namespace Usd = PXR_INTERNAL_NS;
namespace UsdAbc = PXR_INTERNAL_NS;
namespace UsdDraco = PXR_INTERNAL_NS;
namespace UsdGeom = PXR_INTERNAL_NS;
namespace UsdHydra = PXR_INTERNAL_NS;
namespace UsdImagingGL = PXR_INTERNAL_NS;
namespace UsdLod = PXR_INTERNAL_NS;
namespace UsdLux = PXR_INTERNAL_NS;
namespace UsdMedia = PXR_INTERNAL_NS;
namespace UsdMtlx = PXR_INTERNAL_NS;
namespace UsdPhysics = PXR_INTERNAL_NS;
namespace UsdPmc = PXR_INTERNAL_NS;
namespace UsdProc = PXR_INTERNAL_NS;
namespace UsdRender = PXR_INTERNAL_NS;
namespace UsdRi = PXR_INTERNAL_NS;
namespace UsdSemantics = PXR_INTERNAL_NS;
namespace UsdShade = PXR_INTERNAL_NS;
namespace UsdShaders = PXR_INTERNAL_NS;
namespace UsdSkel = PXR_INTERNAL_NS;
namespace UsdUI = PXR_INTERNAL_NS;
namespace UsdUtils = PXR_INTERNAL_NS;
namespace UsdVol = PXR_INTERNAL_NS;
namespace Vdf = PXR_INTERNAL_NS;
namespace Vt = PXR_INTERNAL_NS;
namespace Work = PXR_INTERNAL_NS;
#endif // __swift__

#endif // __SWIFTUSD_USD_OVERLAYS_H__
