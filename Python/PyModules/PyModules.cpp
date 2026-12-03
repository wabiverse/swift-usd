//
// Licensed under the terms set forth in the LICENSE.txt file available at
// https://openusd.org/license.
//

#include "PyModules/PyModules.h"

#include <Python/Python.h>

extern "C" {
PyObject *PyInit__ar();
PyObject *PyInit__cameraUtil();
PyObject *PyInit__execIr();
PyObject *PyInit__geomUtil();
PyObject *PyInit__gf();
PyObject *PyInit__glf();
PyObject *PyInit__kind();
PyObject *PyInit__pcp();
PyObject *PyInit__plug();
PyObject *PyInit__pxOsd();
PyObject *PyInit__sdf();
PyObject *PyInit__sdr();
PyObject *PyInit__tf();
PyObject *PyInit__trace();
PyObject *PyInit__ts();
PyObject *PyInit__usd();
PyObject *PyInit__usdAbc();
PyObject *PyInit__usdAppUtils();
PyObject *PyInit__usdBakeMtlx();
PyObject *PyInit__usdDraco();
PyObject *PyInit__usdGeom();
PyObject *PyInit__usdHydra();
PyObject *PyInit__usdImagingGL();
PyObject *PyInit__usdLod();
PyObject *PyInit__usdLux();
PyObject *PyInit__usdMedia();
PyObject *PyInit__usdMtlx();
PyObject *PyInit__usdPhysics();
PyObject *PyInit__usdPmc();
PyObject *PyInit__usdProc();
PyObject *PyInit__usdProfiles();
PyObject *PyInit__usdRender();
PyObject *PyInit__usdRi();
PyObject *PyInit__usdSemantics();
PyObject *PyInit__usdShade();
PyObject *PyInit__usdSkel();
PyObject *PyInit__usdUI();
PyObject *PyInit__usdUtils();
PyObject *PyInit__usdValidation();
PyObject *PyInit__usdVol();
PyObject *PyInit__usdviewq();
PyObject *PyInit__vt();
PyObject *PyInit__work();
}

void
UsdPythonAddModules(void)
{
  static struct _inittab modules[] = {
    {"pxr.Ar._ar", PyInit__ar},
    {"pxr.CameraUtil._cameraUtil", PyInit__cameraUtil},
    {"pxr.ExecIr._execIr", PyInit__execIr},
    {"pxr.GeomUtil._geomUtil", PyInit__geomUtil},
    {"pxr.Gf._gf", PyInit__gf},
    {"pxr.Glf._glf", PyInit__glf},
    {"pxr.Kind._kind", PyInit__kind},
    {"pxr.Pcp._pcp", PyInit__pcp},
    {"pxr.Plug._plug", PyInit__plug},
    {"pxr.PxOsd._pxOsd", PyInit__pxOsd},
    {"pxr.Sdf._sdf", PyInit__sdf},
    {"pxr.Sdr._sdr", PyInit__sdr},
    {"pxr.Tf._tf", PyInit__tf},
    {"pxr.Trace._trace", PyInit__trace},
    {"pxr.Ts._ts", PyInit__ts},
    {"pxr.Usd._usd", PyInit__usd},
    {"pxr.UsdAbc._usdAbc", PyInit__usdAbc},
    {"pxr.UsdAppUtils._usdAppUtils", PyInit__usdAppUtils},
    {"pxr.UsdBakeMtlx._usdBakeMtlx", PyInit__usdBakeMtlx},
    {"pxr.UsdDraco._usdDraco", PyInit__usdDraco},
    {"pxr.UsdGeom._usdGeom", PyInit__usdGeom},
    {"pxr.UsdHydra._usdHydra", PyInit__usdHydra},
    {"pxr.UsdImagingGL._usdImagingGL", PyInit__usdImagingGL},
    {"pxr.UsdLod._usdLod", PyInit__usdLod},
    {"pxr.UsdLux._usdLux", PyInit__usdLux},
    {"pxr.UsdMedia._usdMedia", PyInit__usdMedia},
    {"pxr.UsdMtlx._usdMtlx", PyInit__usdMtlx},
    {"pxr.UsdPhysics._usdPhysics", PyInit__usdPhysics},
    {"pxr.UsdPmc._usdPmc", PyInit__usdPmc},
    {"pxr.UsdProc._usdProc", PyInit__usdProc},
    {"pxr.UsdProfiles._usdProfiles", PyInit__usdProfiles},
    {"pxr.UsdRender._usdRender", PyInit__usdRender},
    {"pxr.UsdRi._usdRi", PyInit__usdRi},
    {"pxr.UsdSemantics._usdSemantics", PyInit__usdSemantics},
    {"pxr.UsdShade._usdShade", PyInit__usdShade},
    {"pxr.UsdSkel._usdSkel", PyInit__usdSkel},
    {"pxr.UsdUI._usdUI", PyInit__usdUI},
    {"pxr.UsdUtils._usdUtils", PyInit__usdUtils},
    {"pxr.UsdValidation._usdValidation", PyInit__usdValidation},
    {"pxr.UsdVol._usdVol", PyInit__usdVol},
    {"pxr.Usdviewq._usdviewq", PyInit__usdviewq},
    {"pxr.Vt._vt", PyInit__vt},
    {"pxr.Work._work", PyInit__work},
    {nullptr, nullptr},
  };

  PyImport_ExtendInittab(modules);
}
