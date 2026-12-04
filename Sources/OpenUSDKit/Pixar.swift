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

import Foundation
import CxxStdlib

#if canImport(pxr)
  @_exported import pxr

  /// the versioned namespace openusd declares everything in, swift does not look through
  /// the c++ `pxr` namespace's using directive so this names the real one, as apple's does
  public typealias pxr = pxrInternal_v0_26_11__pxrReserved__
#else
  @_exported import OpenUSD

  let SWIFTUSD_EVOLUTION: Int32 = 0

  public typealias Pixar = pxr
#endif

/**
 * ``Pixar``
 *
 * ## Overview
 *
 * The **Pixar** namespace is the top level namespace for all **USD** types in swift.
 * It is the c++ **pxr** namespace, which openusd forwards to its versioned internal
 * namespace, so symbols match a vanilla openusd build and any usd plugin links against them.
 * ``USDOverlays`` declares it. */
public extension Pixar
{
  /**
   * The current version of ``OpenUSDKit``.
   *
   * The semantic versioning used for ``OpenUSDKit`` tracks both the upstream
   * OpenUSD version, as well as the evolution iteration of the ``swift-usd``
   * SwiftPM package, which is setup as follows:
   * - ``PXR_MINOR_VERSION``.``PXR_PATCH_VERSION``.``SWIFTUSD_EVOLUTION`` */
  static let version = String(format: "%d.%02d.%d",
    PXR_MINOR_VERSION,
    PXR_PATCH_VERSION,
    SWIFTUSD_EVOLUTION
  )
}

/* --- xxx --- */
