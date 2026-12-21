/* ----------------------------------------------------------------
 * :: :  O  P  E  N  U  S  D  :                                  ::
 * ----------------------------------------------------------------
 * Licensed under the terms set forth in the LICENSE.txt file, this
 * file is available at https://openusd.org.
 *
 *                   Copyright (C) 2016 Pixar. All Rights Reserved.
 *                              Copyright (C) 2024 Wabi Foundation.
 * ----------------------------------------------------------------
 *  . x x x . o o o . x x x . : : : .    o  x  o    . : : : .
 * ---------------------------------------------------------------- */

import Foundation
// the hydra api is made of openusd types, so every client of it needs them in scope
@_exported import OpenUSDKit

#if canImport(Metal)
  import Metal
  import MetalKit
#else // !canImport(Metal)
  import HgiGL
#endif // canImport(Metal)

public enum Hydra
{
  public class RenderEngine: @unchecked Sendable
  {
    // ----- public hydra render engine api -----
    
    /// The usd stage to render.
    public var stage: UsdStage

    /// The camera driving this view.
    public var viewCamera: Hydra.Camera
    
    /// Called for any key press the viewport itself does not claim (its own
    /// camera / selection bindings take precedence). The argument is the key's
    /// characters ignoring modifiers, (e.g. q). Games can wire this to drive
    /// input, the viewport invokes it on the main thread.
    public var onKeyDown: ((String) -> Void)?
    
    /// Called after a click that resolved to geometry (or with `nil` on a
    /// miss). Set it to react to picks, the viewport invokes it on the main
    /// thread.
    public var onPick: ((PickResult?) -> Void)?
    
    /// The color management mode applied during rendering.
    ///
    /// Expected tokens include:
    /// - `.disabled`: Raw linear color values are passed straight through.
    /// - `.sRGB`: Applies a standard sRGB gamma curve without filmic compression.
    /// - `.openColorIO`: Activates OpenColorIO processing for advanced cinematic
    ///   tonemapping (requires a valid `.ocio` configuration).
    public var colorCorrectionMode: Tf.Token

    /// How finely subdivision surfaces refine, from 1 for the authored cage up to 2,
    /// each tenth one more uniform refinement, the refine level Hydra hands every mesh.
    public var complexity: Float = 1.0
    
    /// The timecode to draw at. Defaults to the stage's authored start, so a
    /// time-sampled asset shows its first real frame instead of an arbitrary
    /// time 0. Set it to scrub or playback animation.
    public var currentTimeCode: Double = 0.0
    
    /// The color of the custom selection outline (RGBA, 0...1). Settable at
    /// runtime, takes effect on the next frame while something is selected.
    /// Defaults to an orange color `(1.0, 0.6, 0.0, 1.0)`.
    public var selectionOutlineColor: Pixar.GfVec4f
    /// The width of the selection outline, in drawable pixels. Settable at runtime.
    /// Defaults to `8` pixels, four points on a retina display.
    public var selectionOutlineWidth: Int32
    /// Set to `false` when the renderer draws the selection outline itself,
    /// picking and the selection state still work the same.
    public var drawsSelectionOutline = true
    
    /// Weak: the app drives the frame, the engine doesn't own the driver.
    public weak var frameDelegate: Hydra.FrameDelegate?
    
    // ------------------------------------------
    
#if canImport(Metal)
    private let hgi: Pixar.HgiMetal
#else // !canImport(Metal)
    private let hgi: Pixar.HgiGL
#endif // canImport(Metal)
    
    #if canImport(UsdImagingGL)
    var engine: UsdImagingGL.Engine!
    #else
    // apple/swiftusd's engine type is a value type:
    // https://github.com/apple/SwiftUsd/issues/27
    var engine: UsdImagingGL.Engine
    #endif
    
    private var populateTask: Task<Void, Never>?

    /// Builds an imaging engine over the pseudo root with a render delegate plugin id, the same
    /// way for each stage the view shows, an empty id lets hydra pick its default delegate.
    private var makeEngine: ((Tf.Token) -> UsdImagingGL.Engine)!

    /// The plugin id of the render delegate drawing the view, see ``setRenderer(_:)``.
    public private(set) var rendererId: String = ""

    /// Picking/selection state.
    var pickState = PickState()
    
    /// The serial queue every frame of engine work runs on, shared with the engine this one was made sharing.
    public let frameQueue: DispatchQueue
    private let frameQueueKey = DispatchSpecificKey<UInt8>()
    
    /// Guards the coast/animation state.
    private let coastLock = NSLock()
    /// Bumped whenever a new coast (flick or focus animation) is scheduled.
    private var coastGeneration: UInt64 = 0
    private var flickActive = false
    private var focusActive = false
    
    private var worldCenter: Pixar.GfVec3d = .init(0.0, 0.0, 0.0)
    private var worldSize: Double = 1.0

    /// The timecode the last frame was actually drawn at. A pick has to test
    /// the same pose that is on screen, on time-sampled geometry, picking
    /// at a different time tests a different pose and the ray lands on whatever
    /// is behind what the user actually clicked.
    var lastRenderTimeCode: Double = 0.0

    /// The last frame's world to clip transform, row major, for row vectors.
    var lastViewProjection: [Double]?

    private var material = Pixar.GlfSimpleMaterial()
    private var sceneAmbient = Pixar.GfVec4f(0.01, 0.01, 0.01, 1.0)

    /// "click-and-flick" coast: keeps orbiting at a decaying velocity after the drag ends,
    /// then settles to a stop (see `flick(deltaYaw:deltaPitch:)`).
    private var flickTimer: Foundation.Timer?
    private var flickVelocity: (yaw: Double, pitch: Double) = (0.0, 0.0)

    private static let flickInterval: TimeInterval = 1.0 / 60.0
    private static let flickDamping: Double = 0.94
    private static let flickThreshold: Double = 0.01
    
    /// "focus" coast: focuses on the selected prim at a set animated duration after a
    /// user presses the respective hotkey (e.g. `f` `F`, `.`) in the viewport, then
    /// settles to a stop.
    private var focusAnimationTimer: Foundation.Timer?
    private static let focusAnimationDuration: TimeInterval = 0.3
    
    // sorted args with default arguments in order from most
    // common to least commonly used, for simplified ergonomics.
    public required init(stage: UsdStage,
                         camera: Hydra.Camera? = nil,
                         selectionColor: Pixar.GfVec4f = Pixar.GfVec4f(1.0, 0.6, 0.0, 1.0),
                         selectionOutlineWidth: Int = 8,
                         colorCorrectionMode: Tf.Token = .sRGB,
                         rendererPluginId: Tf.Token = Tf.Token(),
                         excludedPaths: Sdf.PathVector = Sdf.PathVector(),
                         invisedPaths: Sdf.PathVector = Sdf.PathVector(),
                         sceneDelegateId: SdfPath = SdfPath.absoluteRootPath(),
                         allowAsynchronousSceneProcessing: Bool = false,
                         enableUsdDrawModes: Bool = true,
                         displayUnloadedPrimsWithBounds: Bool = false,
                         gpuEnabled: Bool = true,
                         sharing host: Hydra.RenderEngine? = nil)
    {
      self.stage = stage
      // an engine sharing another's renders on its device and between its frames, never alongside them.
      frameQueue = host?.frameQueue ?? DispatchQueue(label: "hydra.frame", qos: .userInteractive)

      // tag the frame queue before anything can post to it.
      frameQueue.setSpecific(key: frameQueueKey, value: 1)

      self.colorCorrectionMode = colorCorrectionMode
      self.selectionOutlineColor = selectionColor
      self.selectionOutlineWidth = Int32(selectionOutlineWidth)

#if canImport(Metal)
      hgi = host?.hgi ?? HgiMetal.createHgi()
#else // !canImport(Metal)
      hgi = host?.hgi ?? HgiGL.createHgi()
#endif // canImport(Metal)
      
      let driver = HdDriver(name: .renderDriver, driver: hgi.value)

      let make: (Tf.Token) -> UsdImagingGL.Engine =
      { rendererPluginId in
        func create() -> UsdImagingGL.Engine
        {
          UsdImagingGL.Engine.createEngine(
            rootPath: SdfPath.absoluteRootPath(),
            excludedPaths: excludedPaths,
            invisedPaths: invisedPaths,
            sceneDelegateId: sceneDelegateId,
            driver: driver,
            rendererPluginId: rendererPluginId,
            gpuEnabled: gpuEnabled,
            displayUnloadedPrimsWithBounds: displayUnloadedPrimsWithBounds,
            allowAsynchronousSceneProcessing: allowAsynchronousSceneProcessing,
            enableUsdDrawModes: enableUsdDrawModes
          )
        }

        #if canImport(UsdImagingGL)
          let engine = create()
        #else
          // apple/swiftusd's engine type is a value type:
          // https://github.com/apple/SwiftUsd/issues/27
          var engine = create()
        #endif // canImport(UsdImagingGL)
        engine.setEnablePresentation(false)
        #if canImport(UsdImagingGL)
          // we needed to patch the engine to expose SetViewportRenderOutput,
          // so render the id AOVs the selection outline reads while keeping
          // color as the shown output (more than one AOV otherwise causes
          // the viewport to render blank).
          engine.setRendererAovs([.color, .primId, .instanceId, .depth])
          engine.setViewportRenderOutput(.color)
        #else
          // apple/SwiftUsd's engine has no viewport output control, so only
          // color is asked for, a render delegate other than storm renders
          // the depth and id aovs the outline reads alongside it anyway,
          // with storm they come back nil and the outline is skipped.
          engine.setRendererAov(.color)
        #endif // canImport(UsdImagingGL)
        engine.setSelectionColor(selectionColor)
        return engine
      }
      makeEngine = make
      engine = make(rendererPluginId)
      rendererId = engine.currentRendererId.string

      // support for a user provided camera, the default
      // camera is automatically framed to the stage.
      if let camera
      {
        viewCamera = camera
        calculateOriginAndSize()
      }
      else
      {
        viewCamera = Hydra.Camera(isZUp: UsdGeom.getUpAxis(for: stage) == .z)
        setupCamera()
      }
      setupMaterial()

      currentTimeCode = stage.getStartTimeCode()
    }
    
    /// Shows `stage` from now on: the old imaging engine and its renderer go first, so the old
    /// prims are gone before the new stage's sync, then a new engine populates from it and the
    /// camera frames it. Call it on the frame queue.
    public func replaceStage(_ newStage: UsdStage)
    {
      #if canImport(UsdImagingGL)
        engine = nil
      #endif // canImport(UsdImagingGL)
      stage = newStage
      engine = makeEngine(Tf.Token(rendererId))
      pickState = PickState()
      viewCamera = Hydra.Camera(isZUp: UsdGeom.getUpAxis(for: newStage) == .z)
      setupCamera()
      currentTimeCode = newStage.getStartTimeCode()
    }

    /// The render delegates hydra can draw the view with, by plugin id and display name.
    public static var rendererPlugins: [(id: String, name: String)]
    {
      UsdImagingGL.Engine.rendererPlugins().map { ($0.id.string, $0.name) }
    }

    /// Draws the view with the render delegate plugin `id` from now on, the imaging engine is
    /// rebuilt around it and the stage populates again, the camera stays where it is. Safe to
    /// call from any thread.
    public func setRenderer(_ id: String)
    {
      performOnFrameQueue
      {
        guard id != self.rendererId else { return }

        #if canImport(UsdImagingGL)
          self.engine = nil
        #endif // canImport(UsdImagingGL)
        self.engine = self.makeEngine(Tf.Token(id))
        self.rendererId = self.engine.currentRendererId.string
        self.pickState = PickState()
      }
    }

    #if canImport(Hgi)
    public typealias RenderTexture = Optional<Pixar.HgiTexture>
    #else
    public typealias RenderTexture = Pixar.HgiTextureHandle
    #endif
    
    public func render(at timeCode: Double, viewSize: CGSize) -> RenderTexture
    {
      // draws the scene using hydra.
      let cameraTransform = viewCamera.getTransform()
      let frustum = computeFrustum(cameraTransform: cameraTransform, viewSize: viewSize, camera: viewCamera)
      let viewMatrix = frustum.computeViewMatrix()
      let projMatrix = frustum.computeProjectionMatrix()
      engine.setCameraState(modelViewMatrix: viewMatrix, projectionMatrix: projMatrix)
      lastViewProjection = Self.multiply(viewMatrix, projMatrix)

      // viewport setup.
      let viewport = Gf.Vec4d(0, 0, viewSize.width, viewSize.height)
      engine.setRenderViewport(viewport)
      engine.setWindowPolicy(.matchHorizontally)

      // light and material setup.
      // let lights = computeLights(cameraTransform: cameraTransform)
      // engine.setLightingState(lights: lights, material: material, sceneAmbient: sceneAmbient)

      lastRenderTimeCode = timeCode

      var params = UsdImagingGL.RenderParams()
      params.frame = Usd.TimeCode(timeCode)
      params.clearColor = .init(0.0, 0.0, 0.0, 1.0)
      params.colorCorrectionMode = self.colorCorrectionMode
      params.complexity = complexity
      params.showGuides = true
      params.showRender = true
      params.showProxy = true
      params.highlight = false
      params.clipPlanes = viewCamera.gfCamera.clippingPlanes.reduce(into: .init()) { $0.push_back(Pixar.GfVec4d($1)) }

      // render the frame.
      engine.render(rootPrim: stage.getPseudoRoot(), params: params)

      // return the color output.
      return engine.getAovTexture(.color)
    }

    #if canImport(Hgi)
    public typealias AovTexture = Optional<Pixar.HgiTexture>
    #else
    public typealias AovTexture = Optional<Pixar.HgiTextureHandle>
    #endif
    
    /// The id AOV textures the custom selection outline reads. Uses the render
    /// buffer, not the task context, since `getAovTexture` only publishes the
    /// viewport (color) AOV there, so the id AOVs would come back nil.
    public func aovTexture(_ aov: Hd.AovTokens) -> AovTexture
    {
      engine.aovRenderBuffer(aov)
    }

    public func setupCamera()
    {
      calculateOriginAndSize()

      viewCamera.rotation = .init(0.0, 0.0, 0.0)
      viewCamera.focus = worldCenter
      viewCamera.distance = worldSize

      if worldSize <= 16.0
      {
        viewCamera.scaleBias = 1.0
      }
      else
      {
        viewCamera.scaleBias = log2(worldSize / 16.0 * 1.8) / log2(1.8)
      }

      viewCamera.gfCamera.focalLength = 18.0
      viewCamera.standardFocalLength = 18.0
    }

    /// Orbits ("tumbles") the view camera around its focus point - the classic
    /// click-and-drag navigation gesture. Safe to call from any thread.
    public func orbit(deltaYaw: Double, deltaPitch: Double)
    {
      performOnFrameQueue
      {
        self.viewCamera.rotation[1] += deltaYaw
        self.viewCamera.rotation[0] += deltaPitch
      }
    }

    /// Dollies the view camera toward/away from its focus point by a relative
    /// `factor` (e.g. `-0.05` moves it 5% closer, `+0.05` moves it 5% further).
    /// Safe to call from any thread.
    public func dolly(by factor: Double)
    {
      performOnFrameQueue
      {
        self.viewCamera.distance = max(0.01, self.viewCamera.distance * (1.0 + factor))
      }
    }
    
    /// Runs `body` on ``frameQueue``.
    public func performOnFrameQueue(_ body: @escaping @Sendable () -> Void)
    {
      if DispatchQueue.getSpecific(key: frameQueueKey) != nil
      {
        body()
      }
      else
      {
        frameQueue.async(execute: body)
      }
    }
    
    /// Pans ("tracks") the view, `Shift+MMB`. Slides the focus point in the camera's screen
    /// plane so the scene follows the pointer 1:1 at the focus depth. `deltaX`/`deltaY` are
    /// pointer motion in points (AppKit basis: +x right, +y down). `viewHeight` is the viewport
    /// height in the same units. Safe to call from any thread.
    public func pan(deltaX: Double, deltaY: Double, viewHeight: Double)
    {
      guard viewHeight > 0 else { return }
      
      performOnFrameQueue
      {
        // tan(vFOV/2) = (verticalAperture/2) / focalLength,
        // so the world height visible at the focus distance is
        // verticalAperture * distance / focalLength. an orthographic
        // view shows its framed height at any depth.
        let visibleHeight = self.viewCamera.orthographicFraming.map { $0 * self.viewCamera.distance }
          ?? Double(self.viewCamera.gfCamera.verticalAperture) * self.viewCamera.distance
          / max(Double(self.viewCamera.gfCamera.focalLength), 0.001)
        let worldPerPixel = visibleHeight / viewHeight
        
        let (right, up) = self.viewCamera.screenAxes()
        
        // moving the focus opposite the pointer's horizontal motion, and with its
        // vertical motion (screen +y is down, world up is `up`), makes the scene
        // track the cursor.
        self.viewCamera.focus[0] += (up[0] * deltaY - right[0] * deltaX) * worldPerPixel
        self.viewCamera.focus[1] += (up[1] * deltaY - right[1] * deltaX) * worldPerPixel
        self.viewCamera.focus[2] += (up[2] * deltaY - right[2] * deltaX) * worldPerPixel
      }
    }

    /// "click-and-flick": releases the orbit drag with `deltaYaw`/`deltaPitch`
    /// and lets it keep tumbling on its own, decaying that velocity every tick until it
    /// settles to a stop, giving the inertial "coast" you'd expect from a flick gesture.
    /// calling this again (or `stopFlick()`) cancels any coast already in flight.
    public func flick(deltaYaw: Double, deltaPitch: Double)
    {
      guard Thread.isMainThread
      else
      {
        DispatchQueue.main.async { [weak self] in self?.flick(deltaYaw: deltaYaw, deltaPitch: deltaPitch) }
        return
      }
      
      stopFlick()

      guard deltaYaw.magnitude > Self.flickThreshold || deltaPitch.magnitude > Self.flickThreshold
      else { return }

      let generation = beginCoast(.flick)
      flickVelocity = (deltaYaw, deltaPitch)

      let timer = Foundation.Timer(timeInterval: Self.flickInterval as TimeInterval, repeats: true)
      { [weak self] timer in
        guard let self else { timer.invalidate(); return }
        guard self.coastActive(.flick, generation: generation) else { timer.invalidate(); return }

        let velocity = self.flickVelocity
        self.performOnFrameQueue
        {
          guard self.coastActive(.flick, generation: generation) else { return }
          self.viewCamera.rotation[1] += velocity.yaw
          self.viewCamera.rotation[0] += velocity.pitch
        }

        self.flickVelocity.yaw *= Self.flickDamping
        self.flickVelocity.pitch *= Self.flickDamping

        if self.flickVelocity.yaw.magnitude < Self.flickThreshold,
           self.flickVelocity.pitch.magnitude < Self.flickThreshold
        {
          self.coastLock.lock()
          self.flickActive = false
          self.coastLock.unlock()
          timer.invalidate()
          if self.flickTimer === timer { self.flickTimer = nil }
          self.flickVelocity = (0.0, 0.0)
        }
      }

      // `.common` keeps the coast ticking even while a tracking loop
      // (e.g. window resize, scroll) would otherwise starve `.default`.
      RunLoop.current.add(timer, forMode: .common)
      flickTimer = timer
    }

    /// cancels any in-flight `flick` coast (e.g. when a fresh drag begins).
    /// Safe to call from any thread.
    public func stopFlick()
    {
      coastLock.lock()
      flickActive = false
      focusActive = false
      let generation = coastGeneration
      coastLock.unlock()
      
      if Thread.isMainThread
      {
        stopCoastTimers(generation: generation)
      }
      else
      {
        DispatchQueue.main.async { [weak self] in self?.stopCoastTimers(generation: generation) }
      }
    }
    
    private enum Coast
    {
      case flick
      case focus
    }
    
    /// Bumps the coast generation and enables `which`.
    private func beginCoast(_ which: Coast) -> UInt64
    {
      coastLock.lock()
      defer { coastLock.unlock() }
      coastGeneration &+= 1
      switch which
      {
        case .flick: flickActive = true
        case .focus: focusActive = true
      }
      return coastGeneration
    }
    
    /// Whether the coast scheduled at `generation` still owns the timers.
    private func coastActive(_ which: Coast, generation: UInt64) -> Bool
    {
      coastLock.lock()
      defer { coastLock.unlock() }
      guard coastGeneration == generation else { return false }
      switch which
      {
        case .flick: return flickActive
        case .focus: return focusActive
      }
    }
    
    /// Main thread only: tears down the coast timers.
    private func stopCoastTimers(generation: UInt64)
    {
      coastLock.lock()
      let current = coastGeneration
      coastLock.unlock()
      guard current == generation else { return }
      
      flickTimer?.invalidate()
      flickTimer = nil
      flickVelocity = (0.0, 0.0)
      
      focusAnimationTimer?.invalidate()
      focusAnimationTimer = nil
    }

    /// Frames the whole scene, keeping the current orientation `Home`
    /// (View All). Unlike `setupCamera`, it does not reset the rotation.
    /// Safe to call from any thread.
    public func frameAll()
    {
      performOnFrameQueue
      {
        self.stopFlick()
        self.calculateOriginAndSize()
        self.viewCamera.focus = self.worldCenter
        self.viewCamera.distance = max(self.worldSize, 0.01)
      }
    }
    
    /// Frames the last-picked prim, keeping the current orientation `Numpad-.`
    /// (View Selected). Falls back to framing everything on no pick.
    /// Safe to call from any thread.
    public func frameSelected()
    {
      performOnFrameQueue
      {
        self.stopFlick()
        
        // nothing picked -> frames everything.
        guard let path = self.lastPickedPath else { self.frameAll(); return }
        
        // include render purpose so a render-only prim frames
        // rather than coming back empty.
        var bboxCache = self.computeBBoxCache(includeRender: true)
        let bbox = bboxCache.ComputeWorldBound(self.stage.GetPrimAtPath(path))
        
        // something picked but no usable bound -> leaves the view where it is.
        guard !self.isInfiniteBBox(bbox) else { return }
        
        let range = bbox.ComputeAlignedRange()
        guard !range.IsEmpty() else { return }
        
        #if canImport(Gf)
        let targetFocus = (range.GetMin().pointee + range.GetMax().pointee) / 2.0
        #else
        let targetFocus = (range.GetMin() + range.GetMax()) / 2.0
        #endif
        let targetDistance = max(range.GetSize().GetLength(), 0.01)
        
        self.animateCamera(toFocus: targetFocus, distance: targetDistance)
      }
    }
    
    private func animateCamera(toFocus targetFocus: Pixar.GfVec3d, distance targetDistance: Double)
    {
      let generation = beginCoast(.focus)
      let startFocus = SIMD3<Double>(viewCamera.focus[0], viewCamera.focus[1], viewCamera.focus[2])
      let target = SIMD3<Double>(targetFocus[0], targetFocus[1], targetFocus[2])
      let startDistance = viewCamera.distance
      let startTime = Date()
      
      DispatchQueue.main.async { [weak self] in
        guard let self else { return }
        
        self.focusAnimationTimer?.invalidate()
        
        let timer = Foundation.Timer(timeInterval: Self.flickInterval as TimeInterval, repeats: true)
        { [weak self] timer in
          guard let self else { timer.invalidate(); return }
          guard self.coastActive(.focus, generation: generation) else { timer.invalidate(); return }
          
          let t = min(Date().timeIntervalSince(startTime) / Self.focusAnimationDuration, 1.0)
          let eased = 1 - pow(1 - t, 3) // ease-out cubic: fast start, gentle settle.
          
          let focus = startFocus + (target - startFocus) * eased
          let distance = startDistance + (targetDistance - startDistance) * eased
          self.performOnFrameQueue
          {
            guard self.coastActive(.focus, generation: generation) else { return }
            self.viewCamera.focus = Pixar.GfVec3d(focus[0], focus[1], focus[2])
            self.viewCamera.distance = distance
          }
          
          if t >= 1.0
          {
            self.coastLock.lock()
            self.focusActive = false
            self.coastLock.unlock()
            timer.invalidate()
            if self.focusAnimationTimer === timer { self.focusAnimationTimer = nil }
          }
        }

        RunLoop.current.add(timer, forMode: .common)
        self.focusAnimationTimer = timer
      }
    }
    
    /// The six axis-aligned views, for numpad navigation.
    public enum StandardView: Sendable { case front, back, right, left, top, bottom }
    
    /// Snaps to an axis-aligned view, keeping the current focus and distance
    /// (only the orientation changes). Safe to call from any thread.
    public func setStandardView(_ view: StandardView)
    {
      performOnFrameQueue
      {
        self.stopFlick()
        switch view
        {
          case .front:  self.viewCamera.rotation = .init(0.0, 0.0, 0.0)
          case .back:   self.viewCamera.rotation = .init(0.0, 180.0, 0.0)
          case .right:  self.viewCamera.rotation = .init(0.0, -90.0, 0.0)
          case .left:   self.viewCamera.rotation = .init(0.0, 90.0, 0.0)
          case .top:    self.viewCamera.rotation = .init(-90.0, 0.0, 0.0)
          case .bottom: self.viewCamera.rotation = .init(90.0, 0.0, 0.0)
        }
      }
    }

    /// creates a light source located at the camera position.
    //  func computeCameraLight(cameraTransform: Gf.Matrix4d) -> Pixar.GlfSimpleLight
    //  {
    //    let cameraPosition = Pixar.GfVec3f(cameraTransform.ExtractTranslation())
    //
    //    let light = Pixar.GlfSimpleLightCollector.createLight(Pixar.GfVec4f(cameraPosition[0], cameraPosition[1], cameraPosition[2], 1))
    //
    //    return light
    //  }

    // func computeLights(cameraTransform: Gf.Matrix4d) -> Pixar.GlfSimpleLightVector
    // {
    //   error: swift result not found (c:@N@std@S@allocator>#C)
    //
    //   var lightsVec = Pixar.GlfSimpleLightVector()
    //   lightsVec.push_back(computeCameraLight(cameraTransform: cameraTransform))
    //   return lightsVec
    // }

    func setupMaterial()
    {
      let kA = Float(0.2)
      let kS = Float(0.1)

      material.SetAmbient(Pixar.GfVec4f(kA, kA, kA, 1.0))
      material.SetSpecular(Pixar.GfVec4f(kS, kS, kS, 1.0))
      material.SetShininess(Double(32.0))

      sceneAmbient = Pixar.GfVec4f(Float(0.01), Float(0.01), Float(0.01), Float(1.0))
    }

    public func calculateOriginAndSize()
    {
      var bboxCache = computeBBoxCache()

      // per-prim bounds (the model level prims), so a giant
      // skydome or backdrop sphere can be rejected/ignored
      // instead of it dominating the frame and sending our
      // camera way out ~8.6 billion parsecs into the next
      // galactic universe.
      var ranges: [Pixar.GfRange3d] = []
      for top in stage.getPseudoRoot().childPrims
      {
        let kids = top.childPrims
        for prim in (kids.isEmpty ? [top] : kids)
        {
          let box = bboxCache.ComputeWorldBound(prim)
          guard !isInfiniteBBox(box) else { continue }
          let range = box.ComputeAlignedRange()
          if !range.IsEmpty() { ranges.append(range) }
        }
      }

      if let framed = framingRange(from: ranges)
      {
        #if canImport(Gf)
        worldCenter = (framed.GetMin().pointee + framed.GetMax().pointee) / 2.0
        #else
        worldCenter = (framed.GetMin() + framed.GetMax()) / 2.0
        #endif
        worldSize = max(framed.GetSize().GetLength(), 0.01)
        return
      }

      // fallback to whole scene bound, if nothing frameable was found.
      var bbox = bboxCache.ComputeWorldBound(stage.getPseudoRoot())

      #if canImport(Gf)
      if bbox.GetRange().pointee.IsEmpty() || isInfiniteBBox(bbox)
      {
        bbox = Pixar.GfBBox3d(.init(.init(-10, -10, -10), .init(10, 10, 10)))
      }
      #else
      if bbox.GetRange().IsEmpty() || isInfiniteBBox(bbox)
      {
        bbox = Pixar.GfBBox3d(.init(.init(-10, -10, -10), .init(10, 10, 10)))
      }
      #endif

      let world = bbox.ComputeAlignedRange()

      #if canImport(Gf)
      worldCenter = (world.GetMin().pointee + world.GetMax().pointee) / 2.0
      #else
      worldCenter = (world.GetMin() + world.GetMax()) / 2.0
      #endif
      worldSize = world.GetSize().GetLength()
    }

    /// The bound to frame from per-prim `ranges`, dropping any outliers
    /// whose removal collapses the union (a backdrop/skydome that could
    /// otherwise dwarf the actual subject). Returns `nil` when there isnt
    /// something to frame.
    private func framingRange(from ranges: [Pixar.GfRange3d]) -> Pixar.GfRange3d?
    {
      guard !ranges.isEmpty else { return nil }

      var kept = ranges.sorted { diagonal(of: $0) > diagonal(of: $1) }
      while kept.count > 1
      {
        let full = diagonal(of: unionRange(kept))
        let without = diagonal(of: unionRange(Array(kept.dropFirst())))
        // a backdrop makes the union an order of magnitude larger than the rest.
        if without > 0.0, full > 20.0 * without { kept.removeFirst() } else { break }
      }
      return unionRange(kept)
    }

    private func diagonal(of range: Pixar.GfRange3d) -> Double
    {
      range.GetSize().GetLength()
    }

    private func unionRange(_ ranges: [Pixar.GfRange3d]) -> Pixar.GfRange3d
    {
      var lo: Pixar.GfVec3d?
      var hi: Pixar.GfVec3d?
      for range in ranges
      {
        #if canImport(Gf)
        let rmin = range.GetMin().pointee, rmax = range.GetMax().pointee
        #else
        let rmin = range.GetMin(), rmax = range.GetMax()
        #endif
        if let l = lo, let h = hi
        {
          lo = Pixar.GfVec3d(Swift.min(l[0], rmin[0]), Swift.min(l[1], rmin[1]), Swift.min(l[2], rmin[2]))
          hi = Pixar.GfVec3d(Swift.max(h[0], rmax[0]), Swift.max(h[1], rmax[1]), Swift.max(h[2], rmax[2]))
        }
        else { lo = rmin; hi = rmax }
      }
      return Pixar.GfRange3d(lo ?? Pixar.GfVec3d(0.0, 0.0, 0.0),
                             hi ?? Pixar.GfVec3d(0.0, 0.0, 0.0))
    }

    func isInfiniteBBox(_ bbox: Pixar.GfBBox3d) -> Bool
    {
     #if canImport(Gf)
      Double(bbox.GetRange().pointee.GetMin().pointee.GetLength()).isInfinite ||
        Double(bbox.GetRange().pointee.GetMax().pointee.GetLength()).isInfinite
      #else
      Double(bbox.GetRange().GetMin().GetLength()).isInfinite ||
        Double(bbox.GetRange().GetMax().GetLength()).isInfinite
      #endif
    }

    /// A bbox cache over the interactive geometry (default + proxy). Framing a single prim also passes
    /// `includeRender: true`, so a render-purpose prim gets a real bound, whole-scene framing
    /// leaves render out, since some scenes can have a huge render-only skydome/backdrop sphere
    /// that would otherwise blow the "frame all" bound way out past the actual subject.
    /// `a * b` of two row major 4x4 matrices.
    private static func multiply(_ a: Gf.Matrix4d, _ b: Gf.Matrix4d) -> [Double]
    {
      let pa = a.getArray(), pb = b.getArray()
      var out = [Double](repeating: 0, count: 16)
      for r in 0 ..< 4
      {
        for c in 0 ..< 4
        {
          out[r * 4 + c] = (0 ..< 4).reduce(0.0) { $0 + pa[r * 4 + $1] * pb[$1 * 4 + c] }
        }
      }
      return out
    }

    func computeBBoxCache(includeRender: Bool = false, at time: Double? = nil) -> Pixar.UsdGeomBBoxCache
    {
      var purposes = Pixar.TfTokenVector()
      purposes.push_back(UsdGeom.Tokens.default_.token)
      purposes.push_back(UsdGeom.Tokens.proxy.token)
      if includeRender { purposes.push_back(UsdGeom.Tokens.render.token) }

      let useExtentHints = true
      var timeCode = UsdTimeCode.Default()
      if let time
      {
        timeCode = UsdTimeCode(time)
      }
      else if stage.HasAuthoredTimeCodeRange()
      {
        timeCode = UsdTimeCode(stage.GetStartTimeCode())
      }

      let bboxCache = Pixar.UsdGeomBBoxCache(timeCode, purposes, useExtentHints, false)
      return bboxCache
    }

    public func computeFrustum(cameraTransform: Gf.Matrix4d, viewSize: CGSize, camera: Hydra.Camera) -> Gf.Frustum
    {
      var gfCamera = camera.gfCamera
      gfCamera.transform = cameraTransform
      var frustum = gfCamera.frustum

      let targetAspect = Double(viewSize.width) / Double(viewSize.height)
      let near = camera.nearClipOverride ?? 0.1
      let far = camera.farClipOverride ?? {
        // fit far to the loaded stage bounds.
        let cameraWorldPos = cameraTransform.ExtractTranslation()
        let distanceToWorldCenter = (cameraWorldPos - worldCenter).GetLength()
        return max(distanceToWorldCenter + worldSize, 1000.0)
      }()

      if let framing = camera.orthographicFraming
      {
        // an orthographic orbit frames the height its distance calls for, at the view's aspect,
        // seen from far enough back that nothing in the stage falls behind the near plane.
        let height = framing * max(camera.distance, 1e-6)
        let width = height * targetAspect
        let back = max(2.0 * worldSize - camera.distance, 0.0)
        let position = frustum.getPosition()
        let direction = frustum.computeViewDirection()
        frustum.setPosition(Gf.Vec3d(position[0] - direction[0] * back,
                                     position[1] - direction[1] * back,
                                     position[2] - direction[2] * back))
        frustum.SetOrthographic(-0.5 * width, 0.5 * width, -0.5 * height, 0.5 * height, near, far + back)
      }
      else if gfCamera.projection.rawValue == 0
      {
        let hFOVInRadians = 2.0 * atan(0.5 * Double(gfCamera.horizontalAperture) / Double(gfCamera.focalLength))
        let fov = (180.0 * hFOVInRadians) / Double.pi
        frustum.SetPerspective(fov, targetAspect, near, far)

        // the aperture offsets shift the window like a shift lens, in the units of the focal length,
        // on the reference plane one unit in front of the camera.
        let focal = max(Double(gfCamera.focalLength), 1e-6)
        let shiftX = Double(gfCamera.horizontalApertureOffset) / focal
        let shiftY = Double(gfCamera.verticalApertureOffset) / focal
        if shiftX != 0 || shiftY != 0
        {
          let halfHeight = tan(0.5 * hFOVInRadians)
          let halfWidth = halfHeight * targetAspect
          frustum.setWindow(Pixar.GfRange2d(Pixar.GfVec2d(shiftX - halfWidth, shiftY - halfHeight),
                                            Pixar.GfVec2d(shiftX + halfWidth, shiftY + halfHeight)))
        }
      }
      else if !camera.hasOrthographicWindow
      {
        // without a window of its own the apertures frame the view, in tenths of a scene unit as usd
        // measures them, the horizontal aperture already fitted to the image height like a lens.
        let height = Double(gfCamera.horizontalAperture) * 0.1
        let width = height * targetAspect
        frustum.SetOrthographic(-0.5 * width, 0.5 * width, -0.5 * height, 0.5 * height, near, far)
      }
      else
      {
        let left = camera.leftBottomNear[0] * camera.scaleViewport
        let right = camera.rightTopFar[0] * camera.scaleViewport
        let bottom = camera.leftBottomNear[1] * camera.scaleViewport
        let top = camera.rightTopFar[1] * camera.scaleViewport
        let nearPlane = camera.nearClipOverride ?? camera.leftBottomNear[2]
        let farPlane = camera.farClipOverride ?? camera.rightTopFar[2]
        frustum.SetOrthographic(left, right, bottom, top, nearPlane, farPlane)
      }

      return frustum
    }

#if canImport(Metal)
    public var hydraDevice: MTLDevice
    {
      hgi.device
    }

    public func getHgi() -> Pixar.HgiMetal
    {
      hgi
    }
#else // !canImport(Metal)
    public func getHgi() -> Pixar.HgiGL
    {
      hgi
    }
#endif // canImport(Metal)

    public func getEngine() -> UsdImagingGL.Engine
    {
      engine
    }
    
    /// Populates the stage off the main thread if this hasn't already
    /// started, then returns once population is complete. Safe to call
    /// from multiple places - population only actually runs once,
    /// backed by a single memoized task.
    @MainActor
    public func waitUntilSceneReady() async
    {
      if populateTask == nil
      {
        populateTask = Task.detached(priority: .userInitiated) { [self] in
          await withCheckedContinuation { (continuation: CheckedContinuation<Void, Never>) in
            frameQueue.async
            {
              _ = self.render(at: 0, viewSize: CGSize(width: 1, height: 1))
              continuation.resume()
            }
          }
        }
      }
      await populateTask!.value
    }
    
    /// Polls `PollForAsynchronousUpdates()` at a fixed interval, calling
    /// `onChange` on the main actor whenever the engine reports the scene
    /// changed. Requires `allowAsynchronousSceneProcessing: true`
    /// to have been passed at engine construction - otherwise this always returns
    /// `false` and `onChange` is never called, with no error to indicate why.
    ///
    /// Cancel the enclosing `Task` to stop polling.
    @MainActor
    public func poll(every interval: Duration = .milliseconds(16),
                     onChange: @MainActor () -> Void) async
    {
      while !Task.isCancelled
      {
        if engine.PollForAsynchronousUpdates()
        {
          onChange()
        }
        try? await Task.sleep(for: interval)
      }
    }
  }
}
