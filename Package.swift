// swift-tools-version: 6.1
import CompilerPluginSupport
import Foundation
import PackageDescription

// onetbb's library name, libtbb.12.dylib on apple platforms, tbb12.dll on windows, libtbb.so elsewhere
#if os(Windows)
  let tbbLibrary = "tbb12"
#elseif os(Linux) || os(Android) || os(OpenBSD)
  let tbbLibrary = "tbb"
#else
  let tbbLibrary = "tbb.12"
#endif

let package = Package(
  name: "swift-usd",
  platforms: [
    .macOS(.v14),
    .visionOS(.v1),
    .iOS(.v17),
    .tvOS(.v17),
    .watchOS(.v10)
  ],
  products: [
    // --- Monolithic lib for Swift & C++ CMake consumers ---
    // ---------------- Pixar -----
    // ----------- Pixar.Base -----
    // ------------ Pixar.Usd -----
    // .library(
    //   name: "SdrOsl",
    //   targets: ["SdrOsl"]
    // ),
    // -------- Pixar.Imaging -----
    // .library(
    //   name: "HgiVulkan",
    //   targets: ["HgiVulkan"]
    // ),
    // ----- Pixar.UsdImaging -----
    .library(
      name: "USDOverlays",
      targets: ["USDOverlays"]
    ),
    // ----------- Pixar.Exec -----
    // ------- Pixar.UsdValidation -----
    // ----------------- Apps -----
    .executable(
      name: "UsdView",
      targets: ["UsdView"]
    ),
    .executable(
      name: "ousd",
      targets: ["ousd"]
    ),
    .executable(
      name: "Examples",
      targets: ["Examples"]
    ),
    // -------- Swift Plugins -----
    .plugin(
      name: "OpenUSDPlugin",
      targets: ["OpenUSDPlugin"]
    ),
    .plugin(
      name: "UsdGenSchemaPlugin",
      targets: ["UsdGenSchemaPlugin"]
    ),
    // ------------- Rust USD -----
    // .library(
    //   name: "rust-usd",
    //   type: .static,
    //   targets: ["rust-usd"]
    // ),
    // ------- Monolithic USD (single dynamic umbrella) -----
    .library(
      name: "HydraKit",
      targets: ["HydraKit"]
    ),
    .library(
      name: "HydraKitUI",
      targets: ["HydraKitUI"]
    ),
  ],
  dependencies: [
    usd("usd_ar"),
    usd("usd_arch"),
    usd("usd_cameraUtil"),
    usd("usd_ef"),
    usd("usd_esf"),
    usd("usd_esfUsd"),
    usd("usd_exec"),
    usd("usd_execGeom"),
    usd("usd_execIr"),
    usd("usd_execUsd"),
    usd("usd_garch"),
    usd("usd_geomUtil"),
    usd("usd_gf"),
    usd("usd_glf"),
    usd("usd_hd"),
    usd("usd_hdGp"),
    usd("usd_hdMtlx"),
    usd("usd_hdSt"),
    usd("usd_hdStorm"),
    usd("usd_hdar"),
    usd("usd_hdsi"),
    usd("usd_hdx"),
    usd("usd_hf"),
    usd("usd_hgi"),
    usd("usd_hgiGL"),
    usd("usd_hgiInterop"),
    usd("usd_hgiMetal"),
    usd("usd_hio"),
    usd("usd_hioAvif"),
    usd("usd_hioImageIO"),
    usd("usd_hioOiio"),
    usd("usd_hioOpenEXR"),
    usd("usd_hioOpenVDB"),
    usd("usd_js"),
    usd("usd_kind"),
    usd("usd_pcp"),
    usd("usd_pegtl"),
    usd("usd_plug"),
    usd("usd_pxOsd"),
    usd("usd_sdf"),
    usd("usd_sdr"),
    usd("usd_sdrGlslfx"),
    usd("usd_tf"),
    usd("usd_trace"),
    usd("usd_ts"),
    usd("usd_usd"),
    usd("usd_usdAbc"),
    usd("usd_usdAppUtils"),
    usd("usd_usdBakeMtlx"),
    usd("usd_usdDraco"),
    usd("usd_usdExecImaging"),
    usd("usd_usdGeom"),
    usd("usd_usdGeomValidators"),
    usd("usd_usdHydra"),
    usd("usd_usdImaging"),
    usd("usd_usdImagingGL"),
    usd("usd_usdIrImaging"),
    usd("usd_usdLod"),
    usd("usd_usdLodValidators"),
    usd("usd_usdLux"),
    usd("usd_usdLuxValidators"),
    usd("usd_usdMedia"),
    usd("usd_usdMediaValidators"),
    usd("usd_usdMtlx"),
    usd("usd_usdPhysics"),
    usd("usd_usdPhysicsValidators"),
    usd("usd_usdPmc"),
    usd("usd_usdProc"),
    usd("usd_usdProcImaging"),
    usd("usd_usdProfiles"),
    usd("usd_usdRender"),
    usd("usd_usdRi"),
    usd("usd_usdSemantics"),
    usd("usd_usdShade"),
    usd("usd_usdShadeValidators"),
    usd("usd_usdShaders"),
    usd("usd_usdSkel"),
    usd("usd_usdSkelImaging"),
    usd("usd_usdSkelValidators"),
    usd("usd_usdUI"),
    usd("usd_usdUtils"),
    usd("usd_usdUtilsValidators"),
    usd("usd_usdValidation"),
    usd("usd_usdVol"),
    usd("usd_usdVolImaging"),
    usd("usd_vdf"),
    usd("usd_vt"),
    usd("usd_work"),
    .package(url: "https://github.com/moreSwift/swift-cross-ui.git", from: "0.11.0"),
    .package(url: "https://github.com/wabiverse/MetaTBB.git", from: "1.1.2"),
    .package(url: "https://github.com/wabiverse/MetaAlembic.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaDraco.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaPMC.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaMaterialX.git", from: "1.39.8"),
    .package(url: "https://github.com/wabiverse/MetaOpenSubdiv.git", from: "2.0.6"),
    .package(url: "https://github.com/wabiverse/MetaOpenImageIO.git", from: "1.1.2"),
    .package(url: "https://github.com/wabiverse/MetaOpenVDB.git", from: "1.1.3"),
    .package(url: "https://github.com/wabiverse/MetaPtex.git", from: "1.0.0"),
    .package(url: "https://github.com/wabiverse/MetaOpenColorIO.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaOpenEXR.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaImath.git", from: "1.0.1"),
    .package(url: "https://github.com/wabiverse/MetaOneTBB.git", from: "2.0.4"),
    .package(url: "https://github.com/wabiverse/MetaHDF5.git", from: "1.0.0"),
    .package(url: "https://github.com/wabiverse/MetaversePythonFramework.git", from: "3.11.10"),
    .package(url: "https://github.com/swiftlang/swift-syntax", "601.0.0"..<"604.0.0"),
    .package(url: "https://github.com/swiftlang/swift-docc-plugin", from: "1.5.0"),
    .package(url: "https://github.com/apple/swift-log.git", from: "1.17.2"),
    .package(url: "https://github.com/apple/swift-argument-parser", from: "1.8.2"),
    .package(url: "https://github.com/onevcat/Rainbow.git", from: "4.2.2"),
    .package(url: "https://github.com/mxcl/Version.git", from: "2.2.1"),
  ],
  targets: [
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    .target(
      name: "HydraKit",
      dependencies: [
        .target(name: "OpenUSDKit"),
      ],
      resources: [
        .process("Resources")
      ],
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ],
      swiftSettings: [
        .interoperabilityMode(.Cxx),
      ]
    ),

    .target(
      name: "HydraKitUI",
      dependencies: [
        .target(name: "HydraKit"),
      ] + Arch.OS.hydraKitUI,
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ],
      swiftSettings: [
        .interoperabilityMode(.Cxx),
      ]
    ),
    
    .executableTarget(
      name: "UsdView",
      dependencies: [
        .target(name: "OpenUSDKit"),
        .target(name: "HydraKit"),
        .target(name: "HydraKitUI"),
      ],
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ],
      swiftSettings: [
        .interoperabilityMode(.Cxx),
      ]
    ),

    .executableTarget(
       name: "ousd",
       dependencies: [
         .product(name: "Version", package: "Version"),
         .product(name: "ArgumentParser", package: "swift-argument-parser"),
         .product(name: "Logging", package: "swift-log"),
         .product(name: "Rainbow", package: "Rainbow", condition: .when(platforms: Arch.OS.noandroid.platform)),
       ],
       resources: [
         // usd source files that need modifications to work with swift are maintained out of these
         // directories, if a usd source file from upstream pixar is matching any of the respective
         // target/filename(.h|.cpp) patterns within any of these resource directories, the contents
         // of each of the matching upstream pixar files will have their contents replaced with each
         // of the respective source code files found in any of these directories.
         .copy("Resources")
       ],
       cxxSettings: [
         .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
         .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
         .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
         .define("NOMINMAX", .when(platforms: [.windows])),
       ],
       swiftSettings: [
         // already enabled in Swift 6+.
         // .enableUpcomingFeature("BareSlashRegexLiterals"),
       ]
     ),

     .plugin(
       name: "OpenUSDPlugin",
       capability: .command(
         intent: .custom(verb: "openusd", description: """
           Update the version of USD in the current package,
           this will fetch the latest version of USD from the
           Pixar USD repository and update this packages source
           code to the latest version.
           """),
         permissions: [
           .allowNetworkConnections(
             scope: .all(),
             reason: "Updating USD requires network access."
           ),
           .writeToPackageDirectory(
             reason: "Updating USD requires write access."
           ),
         ]
       ),
       dependencies: [
         .target(name: "ousd")
       ]
     ),

    .plugin(
      name: "UsdGenSchemaPlugin",
      capability: .command(
        intent: .custom(verb: "genschema", description: """
          Customize and extend the layers of specific named API atop
          the underlying scene graph with schema definitions defined
          by prims, their properties, and (optionally) their default
          or fallback values.

          The schema definition files are written in a simple, human
          readable, text-based markup language from the (.usda) file
          format. The files are then processed with this plugin tool
          to generate their corresponding C++, Python, and Swift API
          code.

          The generated C++, Python, and Swift code are then sent to
          the compiler to generate their corresponding API code, and
          made available to the USD runtime. Where it can be used to
          bring the schema definition to life, and make it available
          to the end user for use in their own applications, plugins
          and tools.
          """),
        permissions: [
          .allowNetworkConnections(
            scope: .all(),
            reason: "Pixar.Ar may require network access to load assets."
          ),
          .writeToPackageDirectory(
            reason: "Generation of schema code requires write access."
          ),
        ]
      )
    ),

    .macro(
      name: "PixarMacros",
      dependencies: [
        .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
        .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
      ]
    ),

    // .target(
    //   name: "rust-usd",
    //   dependencies: [
    //     .product(name: "Ptex", package: "MetaPtex"),
    //     .product(name: "usd_arch", package: "usd_arch"),
    //   ],
    //   swiftSettings: [
    //     .interoperabilityMode(.Cxx),
    //   ]
    // ),

    .target(
      name: "USDOverlays",
      dependencies: [
        .product(name: "usd_arch", package: "usd_arch"),
        .product(name: "usd_tf", package: "usd_tf"),
        .product(name: "usd_plug", package: "usd_plug"),
        .product(name: "usd_vt", package: "usd_vt"),
        .product(name: "usd_sdf", package: "usd_sdf"),
        .product(name: "usd_usd", package: "usd_usd"),
        .product(name: "usd_usdGeom", package: "usd_usdGeom"),
        .product(name: "usd_usdLux", package: "usd_usdLux"),
        .product(name: "usd_usdShade", package: "usd_usdShade"),
        .product(name: "usd_hgiGL", package: "usd_hgiGL"),
        .product(name: "usd_hgiMetal", package: "usd_hgiMetal", condition: .when(platforms: Arch.OS.apple.platform))
      ],
      exclude: Arch.OS.getExcludes(for: "USDOverlays"),
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
      ]
    ),
    
    .target(
      name: "OpenUSDKitOverlay",
      dependencies: Arch.OS.getOpenUSDKitOverlayTargets(),
      cxxSettings: [
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ]
    ),

    .target(
      name: "OpenUSDKit",
      dependencies: Arch.OS.getOpenUSDTargets() + [.target(name: "OpenUSDKitOverlay")],
      cxxSettings: [
        // enable to debug swift retain/release calls.
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ],
      swiftSettings: [
        .define("DEBUG_PIXAR_BUNDLE"),
        .interoperabilityMode(.Cxx),
      ]
    ),

    .executableTarget(
      name: "Examples",
      dependencies: [
        .target(name: "OpenUSDKit"),
      ],
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ],
      swiftSettings: [
        .interoperabilityMode(.Cxx),
      ]
    ),

    .testTarget(
      name: "OpenUSDKitTests",
      dependencies: [
        .target(name: "OpenUSDKit"),
      ],
      cxxSettings: [
        .define("_ALLOW_COMPILER_AND_STL_VERSION_MISMATCH", .when(platforms: [.windows])),
        .define("_ALLOW_KEYWORD_MACROS", to: "1", .when(platforms: [.windows])),
        .define("static_assert(_conditional, ...)", to: "", .when(platforms: [.windows])),
        .define("NOMINMAX", .when(platforms: [.windows])),
        .define("WIN32_LEAN_AND_MEAN", .when(platforms: [.windows])),
        .define("_LIBCPP_ABI_NO_COMPRESSED_PAIR_PADDING"),
      ],
      swiftSettings: [
        .interoperabilityMode(.Cxx),
      ]
    ),
  ],
  cxxLanguageStandard: .gnucxx17
)

/* --- xxx --- */

/** ------------------------------------------------
 * Just to tidy up the package configuration above,
 * we define some helper functions and types below.
 * ------------------------------------------------ */
enum Arch
{
  /** OS platforms, grouped by family. */
  enum OS
  {
    /// apple devices (macOS, visionOS, iOS, etc).
    case apple
    /// linux distros (ubuntu, centos, etc).
    case linux
    /// microsoft windows.
    case windows
    /// web (wasm).
    case web
    /// everything not windows (apple + linux).
    case nix
    /// everything not linux (apple + windows).
    case applewindows
    /// everything not apple (linux + windows).
    case linwin
    /// only embedded apple devices.
    case embeddedapple
    /// everything not embedded apple devices.
    case noembeddedapple
    /// android devices (Google Pixel, etc).
    case android
    /// everything not android devices.
    case noandroid
    /// everywhere python is available to embed (apple desktop and devices, linux and windows).
    case python

    public var platform: [Platform]
    {
      switch self
      {
        case .apple: [.macOS, .iOS, .visionOS, .tvOS, .watchOS]
        case .linux: [.linux, .android, .openbsd]
        case .windows: [.windows]
        case .web: [.wasi]
        case .nix: [.macOS, .iOS, .visionOS, .tvOS, .watchOS, .linux, .android, .openbsd]
        case .applewindows: [.macOS, .iOS, .visionOS, .tvOS, .watchOS, .windows]
        case .linwin: [.linux, .android, .openbsd, .windows]
        case .embeddedapple: [.iOS, .visionOS, .tvOS, .watchOS]
        case .noembeddedapple: [.macOS, .linux, .android, .openbsd, .windows]
        case .android: [.android]
        case .noandroid: [.macOS, .iOS, .visionOS, .tvOS, .watchOS, .linux, .openbsd, .windows]
        case .python: [.macOS, .iOS, .visionOS, .linux, .windows]
      }
    }

    public static var androidBackend: [Target.Dependency]
    {
      if ProcessInfo.processInfo.environment["SWIFTUSD_ANDROID_SUPPORT_ENABLED"] == "1" {
        return [.product(name: "AndroidBackend", package: "swift-cross-ui", condition: .when(platforms: [.android]))]
      } else {
        return []
      }
    }
    
    /// because the winui backend is finicky on other platforms.
    public static var winUIBackend: [Target.Dependency]
    {
      #if os(Windows)
        [
          .product(name: "WinUIBackend", package: "swift-cross-ui", condition: .when(platforms: [.windows]))
        ]
      #else
        []
      #endif
    }
    
    /// SwiftCrossUI and its platform backend, for the HydraKitUI viewport.
    public static var hydraKitUI: [Target.Dependency]
    {
      return [
        .product(name: "SwiftCrossUI", package: "swift-cross-ui"),
        .product(name: "AppKitBackend", package: "swift-cross-ui", condition: .when(platforms: [.macOS])),
        .product(name: "UIKitBackend", package: "swift-cross-ui", condition: .when(platforms: [.iOS, .visionOS, .tvOS, .watchOS])),
        .product(name: "GtkBackend", package: "swift-cross-ui", condition: .when(platforms: [.linux])),
      ] + winUIBackend + androidBackend
    }

    // use apple's precompiled binaries on darwin platforms,
    // build from source elsewhere or if SWIFTUSD_BUILD_FROM_SOURCE=1
    public static var usesPrecompiledOpenUSD: Bool
    {
      let isOnAndroid = ProcessInfo.processInfo.environment["SWIFTUSD_ANDROID_SUPPORT_ENABLED"] == "1"

      #if os(macOS)
        return !isOnAndroid && ProcessInfo.processInfo.environment["SWIFTUSD_BUILD_FROM_SOURCE"] != "1"
      #else
        // precompiled binaries aren't yet supported on
        // Linux, Android, Windows, or WebAssembly.
        return false
      #endif
    }

    /// the c++ the swift side cannot express against apple's precompiled openusd,
    /// empty when openusd is built from source since swift-usd patches it in there
    public static func getOpenUSDKitOverlayTargets() -> [Target.Dependency]
    {
      guard usesPrecompiledOpenUSD else { return [] }
      return [.product(name: "OpenUSD", package: "SwiftUsd", condition: .when(platforms: Arch.OS.apple.platform))]
    }

    public static func getOpenUSDTargets() -> [Target.Dependency]
    {
      if !usesPrecompiledOpenUSD {
        FileHandle.standardError.write("Building OpenUSD from source\n".data(using: .utf8)!)
        return [
          // ---------- base. ------
          .product(name: "usd_arch", package: "usd_arch"),
          .product(name: "usd_tf", package: "usd_tf"),
          .product(name: "usd_js", package: "usd_js"),
          .product(name: "usd_gf", package: "usd_gf"),
          .product(name: "usd_trace", package: "usd_trace"),
          .product(name: "usd_vt", package: "usd_vt"),
          .product(name: "usd_work", package: "usd_work"),
          .product(name: "usd_pegtl", package: "usd_pegtl"),
          .product(name: "usd_plug", package: "usd_plug"),
          .product(name: "usd_ts", package: "usd_ts"),
          // ----------- usd. ------
          .product(name: "usd_ar", package: "usd_ar"),
          .product(name: "usd_kind", package: "usd_kind"),
          .product(name: "usd_sdf", package: "usd_sdf"),
          .product(name: "usd_pcp", package: "usd_pcp"),
          .product(name: "usd_usd", package: "usd_usd"),
          .product(name: "usd_sdr", package: "usd_sdr"),
          .product(name: "sdrGlslfx", package: "usd_sdrGlslfx"),
          // .target(name: "SdrOsl"),
          .product(name: "usd_usdGeom", package: "usd_usdGeom"),
          .product(name: "usd_usdShade", package: "usd_usdShade"),
          .product(name: "usd_usdLod", package: "usd_usdLod"),
          .product(name: "usd_usdLux", package: "usd_usdLux"),
          .product(name: "usd_usdHydra", package: "usd_usdHydra"),
          .product(name: "usdAbc", package: "usd_usdAbc"),
          .product(name: "usdDraco", package: "usd_usdDraco"),
          .product(name: "usd_usdMedia", package: "usd_usdMedia"),
          .product(name: "usdPmc", package: "usd_usdPmc"),
          .product(name: "usd_usdMtlx", package: "usd_usdMtlx"),
          .product(name: "usd_usdPhysics", package: "usd_usdPhysics"),
          .product(name: "usd_usdProc", package: "usd_usdProc"),
          .product(name: "usd_usdProfiles", package: "usd_usdProfiles"),
          .product(name: "usd_usdRender", package: "usd_usdRender"),
          .product(name: "usd_usdRi", package: "usd_usdRi"),
          .product(name: "usd_usdSkel", package: "usd_usdSkel"),
          .product(name: "usd_usdUI", package: "usd_usdUI"),
          .product(name: "usd_usdUtils", package: "usd_usdUtils"),
          .product(name: "usd_usdVol", package: "usd_usdVol"),
          // ------- imaging. ------
          .product(name: "usd_cameraUtil", package: "usd_cameraUtil"),
          .product(name: "usd_garch", package: "usd_garch"),
          .product(name: "usd_geomUtil", package: "usd_geomUtil"),
          .product(name: "usd_glf", package: "usd_glf"),
          .product(name: "usd_hf", package: "usd_hf"),
          .product(name: "usd_hd", package: "usd_hd"),
          .product(name: "usd_hdar", package: "usd_hdar"),
          .product(name: "usd_hdMtlx", package: "usd_hdMtlx"),
          .product(name: "usd_hdsi", package: "usd_hdsi"),
          .product(name: "usd_hdSt", package: "usd_hdSt"),
          .product(name: "hdStorm", package: "usd_hdStorm"),
          .product(name: "usd_hdx", package: "usd_hdx"),
          .product(name: "usd_hdGp", package: "usd_hdGp"),
          .product(name: "usd_hgi", package: "usd_hgi"),
          .product(name: "usd_hgiMetal", package: "usd_hgiMetal", condition: .when(platforms: Arch.OS.apple.platform)),
          // .target(name: "HgiVulkan", condition: .when(platforms: Arch.OS.linux.platform)),
          .product(name: "usd_hgiGL", package: "usd_hgiGL"),
          .product(name: "usd_hgiInterop", package: "usd_hgiInterop"),
          .product(name: "usd_hio", package: "usd_hio"),
          .product(name: "hioAvif", package: "usd_hioAvif"),
          .product(name: "hioImageIO", package: "usd_hioImageIO", condition: .when(platforms: Arch.OS.apple.platform)),
          .product(name: "hioOiio", package: "usd_hioOiio"),
          .product(name: "hioOpenEXR", package: "usd_hioOpenEXR"),
          // linked like any other library, swift never imports it so openvdb's
          // includes inside its own namespaces never meet clang modules
          .product(name: "usd_hioOpenVDB", package: "usd_hioOpenVDB"),
          .product(name: "usd_pxOsd", package: "usd_pxOsd"),
          // --- usd imaging. ------
          .product(name: "usdShaders", package: "usd_usdShaders"),
          .product(name: "usd_usdImaging", package: "usd_usdImaging"),
          .product(name: "usd_usdImagingGL", package: "usd_usdImagingGL"),
          .product(name: "usd_usdIrImaging", package: "usd_usdIrImaging"),
          .product(name: "usd_usdExecImaging", package: "usd_usdExecImaging"),
          .product(name: "usd_usdSkelImaging", package: "usd_usdSkelImaging"),
          .product(name: "usd_usdVolImaging", package: "usd_usdVolImaging"),
          .product(name: "usd_usdSemantics", package: "usd_usdSemantics"),
          .product(name: "usd_usdProcImaging", package: "usd_usdProcImaging"),
          .product(name: "usd_usdAppUtils", package: "usd_usdAppUtils"),
          // vanilla builds it wherever opengl is, never on ios or visionos
          .product(name: "usd_usdBakeMtlx", package: "usd_usdBakeMtlx", condition: .when(platforms: [.macOS, .linux, .windows])),
          // ----------- exec. ------
          .product(name: "usd_vdf", package: "usd_vdf"),
          .product(name: "usd_esf", package: "usd_esf"),
          .product(name: "usd_ef", package: "usd_ef"),
          .product(name: "usd_esfUsd", package: "usd_esfUsd"),
          .product(name: "usd_exec", package: "usd_exec"),
          .product(name: "usd_execUsd", package: "usd_execUsd"),
          .product(name: "usd_execGeom", package: "usd_execGeom"),
          .product(name: "usd_execIr", package: "usd_execIr"),
          // --- usd validation. ------
          .product(name: "usd_usdValidation", package: "usd_usdValidation"),
          .product(name: "usd_usdGeomValidators", package: "usd_usdGeomValidators"),
          .product(name: "usd_usdPhysicsValidators", package: "usd_usdPhysicsValidators"),
          .product(name: "usd_usdShadeValidators", package: "usd_usdShadeValidators"),
          .product(name: "usd_usdSkelValidators", package: "usd_usdSkelValidators"),
          .product(name: "usd_usdUtilsValidators", package: "usd_usdUtilsValidators"),
          .product(name: "usd_usdLodValidators", package: "usd_usdLodValidators"),
          .product(name: "usd_usdLuxValidators", package: "usd_usdLuxValidators"),
          .product(name: "usd_usdMediaValidators", package: "usd_usdMediaValidators"),
          // --- console logging. ---
          .product(name: "Logging", package: "swift-log"),
          .product(name: "Rainbow", package: "Rainbow", condition: .when(platforms: Arch.OS.noandroid.platform)),
          // -------- macros. ------
          .target(name: "PixarMacros"),
          // -----------------------
          .target(name: "USDOverlays"),
        ]
      } else {
        FileHandle.standardError.write("Using precompiled OpenUSD libraries from apple/SwiftUsd\n".data(using: .utf8)!)
        return [
          .product(name: "OpenUSD", package: "SwiftUsd", condition: .when(platforms: Arch.OS.apple.platform)),
          .product(name: "Logging", package: "swift-log"),
          .product(name: "Rainbow", package: "Rainbow", condition: .when(platforms: Arch.OS.noandroid.platform)),
          .target(name: "PixarMacros"),
        ]
      }
    }
    
    public static func getExcludes(for target: String) -> [String]
    {
      switch target {
        case "Arch":
          #if !os(macOS)
            return [
              "darwin.mm",
            ]
          #else
            return []
          #endif
        case "Garch":
          #if !os(macOS)
            return [
              "glPlatformContextDarwin.mm",
              "glPlatformDebugWindowDarwin.mm",
            ]
          #else
            return []
          #endif
        case "HgiInterop":
          #if !os(macOS)
            return [
              "metal.mm",
              "hgiInterop.mm",
            ]
          #else
            return []
          #endif
        case "USDOverlays":
          #if !os(macOS)
            return [
              "HgiMetalOverlay.mm",
            ]
          #else
            return []
          #endif
        default:
          return []
      }
    }
  }
}

/// one pxr python module, the wrappers of an openusd library linked into whatever embeds python
struct PythonModule
{
  /// wrappers more than one module has, they all end up in one executable
  static let shared = ["Types", "Tokens", "Notice", "Registry", "Metrics", "Diagnostic", "Camera"]

  let target: Target

  init(_ library: String, name: String? = nil, dependency: Target.Dependency? = nil)
  {
    let name = name ?? library.prefix(1).lowercased() + library.dropFirst()
    let module = name.prefix(1).uppercased() + name.dropFirst()

    target = .target(
      name: "Py\(library)",
      dependencies: [
        dependency ?? .product(name: "usd_\(name)", package: "usd_\(name)"),
        .product(name: "CPython", package: "MetaversePythonFramework"),
      ],
      path: "Python/Py\(library)",
      cxxSettings: [
        .define("PXR_PYTHON_SUPPORT_ENABLED", to: "1"),
        .define("MFB_PACKAGE_NAME", to: name),
        .define("MFB_ALT_PACKAGE_NAME", to: name),
        .define("MFB_PACKAGE_MODULE", to: module),
      ] + Self.shared.map { .define("wrap\($0)", to: "wrap\(library)\($0)") }
    )
  }

  static var all: [PythonModule]
  {
    [
      "Tf", "Gf", "Trace", "Work", "Plug", "Vt", "Ts", "Ar", "Kind", "Sdf", "Sdr", "Pcp", "Usd", "UsdGeom", "UsdVol",
      "UsdMedia", "UsdShade", "UsdLod", "UsdLux", "UsdProc", "UsdProfiles", "UsdRender", "UsdHydra", "UsdRi",
      "UsdSemantics", "UsdSkel", "UsdUI", "UsdUtils", "UsdPhysics", "UsdMtlx", "ExecIr", "UsdValidation", "CameraUtil",
      "PxOsd", "GeomUtil", "Glf", "UsdImagingGL", "UsdAppUtils", "UsdBakeMtlx",
    ].map { PythonModule($0) } + [
      PythonModule("UsdAbc", dependency: .product(name: "usdAbc", package: "usd_usdAbc")),
      PythonModule("UsdDraco", dependency: .product(name: "usdDraco", package: "usd_usdDraco")),
      PythonModule("UsdPmc", dependency: .product(name: "usdPmc", package: "usd_usdPmc")),
      PythonModule("UsdViewQ", name: "usdviewq", dependency: .target(name: "UsdViewQ")),
    ]
  }
}

// the pxr python modules, for a mac app that embeds python and builds openusd from source
#if os(macOS)
  if !Arch.OS.usesPrecompiledOpenUSD
  {
    package.products.append(.library(name: "UsdPython", targets: ["UsdPython"]))
    package.dependencies.append(usd("usd_python"))

    package.targets += PythonModule.all.map(\.target) + [
      .target(
        name: "UsdViewQ",
        dependencies: [
          .product(name: "usd_hd", package: "usd_hd"),
          .product(name: "usd_usdGeom", package: "usd_usdGeom"),
          .product(name: "usd_usdUI", package: "usd_usdUI"),
          .product(name: "usd_usdImagingGL", package: "usd_usdImagingGL"),
        ],
        cxxSettings: [
          .define("PXR_PYTHON_SUPPORT_ENABLED", to: "1"),
          .define("MFB_PACKAGE_NAME", to: "usdviewq"),
          .define("MFB_ALT_PACKAGE_NAME", to: "usdviewq"),
          .define("MFB_PACKAGE_MODULE", to: "Usdviewq"),
          .define("USDVIEWQ_EXPORTS", to: "1"),
        ]
      ),

      .target(
        name: "PyModules",
        dependencies: PythonModule.all.map { .target(name: $0.target.name) } + [
          // what the wrappers call besides the library they wrap
          .product(name: "usd_arch", package: "usd_arch"),
          .product(name: "usd_js", package: "usd_js"),
          .product(name: "usd_python", package: "usd_python"),
          .product(name: tbbLibrary, package: "MetaOneTBB"),
          .product(name: "CPython", package: "MetaversePythonFramework"),
        ],
        path: "Python/PyModules"
      ),

      .target(
        name: "UsdPython",
        dependencies: ["PyModules"],
        path: "Python/UsdPython",
        resources: [
          .copy("Resources/pxr")
        ]
      ),
    ]
  }
#endif

// apple's precompiled openusd, fetched only where it's used
if Arch.OS.usesPrecompiledOpenUSD
{
  package.dependencies.append(.package(url: "https://github.com/apple/SwiftUsd.git", from: "9.0.0"))
}

/// an openusd library package, from github or from a local folder of all of them
func usd(_ name: String) -> Package.Dependency
{
  if let root = ProcessInfo.processInfo.environment["SWIFTUSD_PACKAGES"] {
    return .package(path: "\(root)/\(name)")
  }
  return .package(url: "https://github.com/wabiverse/\(name).git", exact: "26.11.8")
}
