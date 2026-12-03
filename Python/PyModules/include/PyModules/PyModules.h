//
// Licensed under the terms set forth in the LICENSE.txt file available at
// https://openusd.org/license.
//
#ifndef __PXR_PY_MODULES_H__
#define __PXR_PY_MODULES_H__

#ifdef __cplusplus
extern "C" {
#endif

/// makes the c++ half of every pxr module part of the interpreter, call it before python starts
void UsdPythonAddModules(void);

#ifdef __cplusplus
}
#endif

#endif  // __PXR_PY_MODULES_H__
