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

import Foundation
import OpenUSDKit
import HydraKit
import HydraKitUI
import SwiftCrossUI

/**
 * ``UsdView``
 *
 * ## Overview
 *
 * A "run everywhere" USD viewer, written entirely in Swift.
 *
 * ``UsdView`` pairs **Hydra** - Pixar's USD imaging engine - with
 * **SwiftCrossUI** to bring one SwiftUI-style codebase to every platform
 * Swift reaches: macOS, iOS, visionOS, Linux, Windows, and Android. Browsing,
 * inspecting, and orbiting USD stages with platform native UI everywhere. */
@main
struct UsdView: App
{
  typealias Backend = PlatformBackend

  /// the active usd stage.
  let stage: UsdStage
  /// the hydra rendering engine.
  let engine: Hydra.RenderEngine
  /// the hydra frame delegate.
  let driver: UsdView.FrameDelegate
  /// every registered render delegate, by plugin id and display name.
  let renderers: [(id: String, name: String)]

  public init()
  {
    // register all usd plugins & resources.
    Pixar.Bundler.shared.setup(.resources)

    // create new or open (--usd) stage.
    stage = UsdView.createOrOpenScene()

    // setup hydra to render the usd stage.
    engine = Hydra.RenderEngine(stage: stage)
    
    // setup usdview's hydra frame delegate, for general
    // animation playback across different stages.
    driver = UsdView.FrameDelegate(stage: stage, hydra: engine)

    // every render delegate hydra found, for the viewport's renderer menu.
    renderers = Hydra.RenderEngine.rendererPlugins

    Msg.logger.log(level: .info, "UsdView launched | USD v\(Pixar.version).")
  }

  #if os(Android)
    /// the app's private files folder, read here since swift 6.3 refuses the pixar namespace in AppUtils
    nonisolated static var filesDir: String
    {
      Pixar.Bundler.androidFilesDir
    }
  #endif

  @State private var selectedPath: String? = nil
  @State private var isReady = false
  /// the display name of the render delegate drawing the viewport.
  @State private var rendererName: String? = nil

  var body: some Scene
  {
    WindowGroup("UsdView") {
      SplitPane(spacing: 0) {
        PrimBrowserView(stage: stage, selectedPath: $selectedPath)
          .sidebarFrame()

        VStack(spacing: 0) {
          RendererMenu(names: renderers.map(\.name), selection: $rendererName.onChange { name in
            guard let id = renderers.first(where: { $0.name == name })?.id else { return }
            engine.setRenderer(id)
          })

          Divider()

          Hydra.Viewport(engine: engine)
            .if(!isReady) { view in
              view.overlay {
                ProgressView("Loading Stage...")
              }
            }
        }
      }
      .splitPaneMinSize()
      .colorScheme(.dark)
      .task
      {
        await engine.waitUntilSceneReady()
        rendererName = renderers.first(where: { $0.id == engine.rendererId })?.name
        isReady = true
      }
    }
  }
}

/// The bar above the viewport that picks the render delegate drawing it.
struct RendererMenu: View
{
  let names: [String]
  @Binding var selection: String?

  var body: some View
  {
    HStack(spacing: 8) {
      Text("Renderer")
        .foregroundColor(.gray)

      Picker(of: names, selection: $selection)

      Spacer()
    }
    .padding(.horizontal, 10)
    .padding(.vertical, 6)
  }
}
