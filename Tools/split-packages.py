#!/usr/bin/env python3
# splits swift-usd's openusd targets into one swiftpm package per openusd library
# each package vends a dynamic product named after the vanilla library, so the build
# produces libusd_tf.dylib, libusd_sdf.dylib and the rest with vanilla install names
# that any usd plugin linked against a vanilla openusd install resolves to
#
# usage: Tools/split-packages.py <output-dir> [--version 26.11.4] [--org https://github.com/wabiverse] [--root Package.swift]
# --root also writes swift-usd's own manifest with the openusd targets swapped for those packages

import argparse
import os
import re
import shutil
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

# the swift-usd targets that are openusd itself, everything else stays in swift-usd
OPENUSD = [
  "pxr", "PxrBoost", "PxrPython", "Arch", "Tf", "Js", "Gf", "Trace", "Vt", "Work", "Pegtl", "Plug", "Ts",
  "Ar", "Kind", "Sdf", "Pcp", "Usd", "Sdr", "UsdGeom", "UsdShade", "UsdShaders", "UsdLod",
  "UsdLux", "UsdHydra", "SdrGlslfx", "UsdAbc", "UsdDraco", "UsdPmc", "UsdMedia", "UsdMtlx",
  "UsdPhysics", "UsdProc", "UsdRender", "UsdRi", "UsdSkel", "UsdUI", "UsdUtils", "UsdVol",
  "UsdProfiles", "CameraUtil", "Hf", "PxOsd", "Hd", "Garch", "Hgi", "HgiMetal", "HgiGL",
  "HgiInterop", "Hio", "HioAVIF", "HioImageIO", "HioOIIO", "HioOpenEXR", "HioOpenVDB", "Glf",
  "GeomUtil", "HdSi", "HdMtlx", "HdSt", "HdStorm", "Hdx", "HdGp", "HdAr", "UsdImaging",
  "UsdImagingGL", "Vdf", "Esf", "Ef", "EsfUsd", "Exec", "ExecUsd", "ExecGeom", "ExecIr",
  "UsdValidation", "UsdGeomValidators", "UsdPhysicsValidators", "UsdShadeValidators",
  "UsdSkelValidators", "UsdUtilsValidators", "UsdLodValidators", "UsdLuxValidators",
  "UsdMediaValidators", "UsdExecImaging", "UsdIRImaging", "UsdSkelImaging", "UsdVolImaging",
  "UsdSemantics", "UsdProcImaging", "UsdAppUtils", "UsdBakeMtlx",
]

# libraries whose vanilla name is not just the target name with a lowercase first letter
VANILLA_NAMES = {
  "PxrBoost": "boost",
  "PxrPython": "python",
  "HdSi": "hdsi",
  "HdAr": "hdar",
  "UsdIRImaging": "usdIrImaging",
  "HioAVIF": "hioAvif",
  "HioOIIO": "hioOiio",
}

# vanilla installs these as loadable plugins (plugin/usd/hdStorm.dylib), not libusd_ libraries
PLUGINS = {"HdStorm", "UsdShaders", "SdrGlslfx", "UsdAbc", "UsdDraco", "UsdPmc",
           "HioAVIF", "HioImageIO", "HioOIIO", "HioOpenEXR"}

# what each package's .gitignore leaves out
IGNORED = [".build/", ".swiftpm/", ".index-build/", "DerivedData/", "xcuserdata/", "*.xcuserstate", ".vscode/", ".idea/",
           "__pycache__/", "*.pyc", "*.swp", ".DS_Store", "Package.resolved"]

# pxr is the namespace header target, it ships inside the arch package
HOSTED = {"pxr": "Arch"}


def vanilla_name(target):
  return VANILLA_NAMES.get(target, target[0].lower() + target[1:])


def package_for(target):
  return "usd_" + vanilla_name(HOSTED.get(target, target))


def product_for(target):
  target = HOSTED.get(target, target)
  return vanilla_name(target) if target in PLUGINS else "usd_" + vanilla_name(target)


def read_manifest():
  with open(os.path.join(ROOT, "Package.swift")) as f:
    return f.read()


def target_blocks(manifest):
  start = manifest.index("  targets: [\n") + len("  targets: [\n")
  end = manifest.index("\n  ],\n  cxxLanguageStandard")
  body = manifest[start:end]
  pattern = r"(    \.(?:target|executableTarget|binaryTarget|plugin|macro|testTarget)\(\n.*?\n    \),?)(?=\n|$)"
  blocks = {}
  for block in re.findall(pattern, body, re.S):
    name = re.search(r'name: "([^"]+)"', block).group(1)
    blocks[name] = block.rstrip(",")
  return blocks


def external_dependencies(manifest):
  start = manifest.index("  dependencies: [\n")
  end = manifest.index("\n  ],", start)
  deps = {}
  for line in manifest[start:end].splitlines():
    m = re.search(r'\.package\(url: "([^"]+)"', line)
    if m:
      identity = m.group(1).rstrip("/").split("/")[-1].removesuffix(".git").lower()
      deps[identity] = line.strip().rstrip(",")
  # the root appends apple's prebuilt package conditionally, never needed here
  return deps


def helpers(manifest):
  # the platform groups and per platform source excludes the target blocks refer to
  # every case from the first group to the last one before the platform switch
  cases = re.search(r"(    /// apple devices.*?\n)\n    public var platform", manifest, re.S).group(1)
  platform = re.search(r"(    public var platform: \[Platform\]\n    \{.*?\n    \}\n)", manifest, re.S).group(1)
  excludes = re.search(r"(    public static func getExcludes\(for target: String\) -> \[String\]\n    \{.*?\n    \}\n)", manifest, re.S).group(1)
  return f"enum Arch\n{{\n  enum OS\n  {{\n{cases}\n{platform}\n{excludes}  }}\n}}\n"


def tbb_name(manifest):
  # the name onetbb's library goes by on each platform, top level code needs it before the package
  return re.search(r"(// onetbb's library name.*?\n#endif\n)", manifest, re.S).group(1)


def target_dependency(match, host):
  name = match.group(1)
  rest = match.group(2) or ""
  if name not in OPENUSD:
    return match.group(0)
  if package_for(name) == host:
    return f'.target(name: "{name}"{rest})'
  return f'.product(name: "{product_for(name)}", package: "{package_for(name)}"{rest})'


def rewrite_block(block, host):
  # every openusd target dependency becomes a product of that library's own package
  block = re.sub(r'\.target\(name: "([^"]+)"(, condition: [^\n]*?)?\)', lambda m: target_dependency(m, host), block)
  block = re.sub(r'^(\s+)"([A-Za-z]+)",?$',
                 lambda m: m.group(0) if m.group(2) not in OPENUSD else
                 f'{m.group(1)}.product(name: "{product_for(m.group(2))}", package: "{package_for(m.group(2))}"),',
                 block, flags=re.M)
  return block


def used_packages(block):
  return set(re.findall(r'package: "([^"]+)"', block))


def direct_openusd(block):
  # openusd targets a block depends on without a platform condition
  names = re.findall(r'\.target\(name: "([^"]+)"\)', block) + re.findall(r'^\s+"([A-Za-z]+)",?$', block, re.M)
  return [n for n in names if n in OPENUSD]


def closure(target, blocks):
  seen, stack = set(), list(direct_openusd(blocks[target]))
  while stack:
    name = stack.pop()
    if name in seen:
      continue
    seen.add(name)
    stack.extend(direct_openusd(blocks[name]))
  return seen


def meta_products(block):
  # the c and c++ products a block links, whole lines so a variable name or a platform condition survives
  return set(re.findall(r'\.product\(name: [^,\n]+, package: "Meta[^"]+"(?:, condition: [^\n]*\))?\)', block))


def link_closure(block, target, blocks, host):
  # vanilla links every library against all the libusd libraries below it, not just the direct ones,
  # and two level namespace binds a symbol to the library the linker found it in, so match that
  have = set(re.findall(r'\.product\(name: "([^"]+)", package: "([^"]+)"', block))
  below = closure(target, blocks)
  wanted = {(product_for(n), package_for(n)) for n in below if package_for(n) != host}
  extra = [f'.product(name: "{p}", package: "{k}")' for p, k in sorted(wanted - have)]
  # c and c++ libraries a lower library's headers call inline, like tbb through tf and python through vt
  # swift packages stay with the target that names them, a static swift product linked twice is duplicated
  named = {re.match(r'\.product\(name: [^,]+, package: "[^"]+"', p).group(0) for p in meta_products(block)}
  for product in sorted(set().union(*(meta_products(blocks[n]) for n in below))):
    key = re.match(r'\.product\(name: [^,]+, package: "[^"]+"', product).group(0)
    if key not in named:
      named.add(key)
      extra.append(product)
  if not extra:
    return block
  lines = "".join(f"        {e},\n" for e in extra)
  return block.replace("      dependencies: [\n", "      dependencies: [\n" + lines, 1)


def manifest_for(package, targets, blocks, externals, platforms, helper_code, tbb_code, version, org):
  product = product_for(targets[-1])
  rewritten = [rewrite_block(blocks[t], package) for t in targets]
  rewritten[-1] = link_closure(rewritten[-1], targets[-1], blocks, package)
  # usd_python's sources need python's headers, android has none
  python = 'package: "usd_python"'
  rewritten = [b.replace(python + ")", python + ", condition: .when(platforms: Arch.OS.python.platform))") for b in rewritten]
  packages = set().union(*(used_packages(b) for b in rewritten)) - {package}
  usd = sorted(p for p in packages if p.startswith("usd_"))
  other = sorted(p for p in packages if not p.startswith("usd_"))
  missing = [p for p in other if p.lower() not in externals]
  if missing:
    sys.exit(f"{package}: unknown external packages {missing}")

  deps = [f'    usd("{p}"),' for p in usd] + [f"    {externals[p.lower()]}," for p in sorted(set(o.lower() for o in other))]
  targets_list = ", ".join(f'"{t}"' for t in targets)
  return f'''// swift-tools-version: 6.1
// generated by swift-usd/Tools/split-packages.py, edit the generator instead
import Foundation
import PackageDescription

{tbb_code}
/// every openusd library is its own dynamic library like upstream's
/// swift before 6.4 plans a build by walking every path between dynamic libraries and never finishes with this many
#if compiler(>=6.4)
let libraryType: Product.Library.LibraryType? = .dynamic
#else
let libraryType: Product.Library.LibraryType? = nil
#endif

let package = Package(
  name: "{package}",
{platforms}
  products: [
    .library(
      name: "{product}",
      type: libraryType,
      targets: [{targets_list}]
    ),
  ],
  dependencies: [
{chr(10).join(deps)}
  ],
  targets: [
{(','+chr(10)+chr(10)).join(rewritten)},
  ],
  cxxLanguageStandard: .gnucxx17
)

/// a sibling openusd library package, from github or from a local folder of all of them
func usd(_ name: String) -> Package.Dependency
{{
  if let root = ProcessInfo.processInfo.environment["SWIFTUSD_PACKAGES"] {{
    return .package(path: "\\(root)/\\(name)")
  }}
  return .package(url: "{org}/\\(name).git", exact: "{version}")
}}

{helper_code}'''


def root_manifest(manifest, blocks, version, org):
  # swift-usd keeps its swift layers and depends on the usd_ packages for openusd itself
  out = manifest
  for name in OPENUSD:
    out = out.replace(blocks[name] + ",\n\n", "", 1).replace(blocks[name] + ",\n", "", 1)
  for name in OPENUSD + ["swiftusd_m"]:
    out = re.sub(r'    \.library\(\n      name: "%s",\n.*?\n    \),\n' % re.escape(name), "", out, count=1, flags=re.S)
  out = re.sub(r'\.target\(name: "([^"]+)"(, condition: [^\n]*?)?\)', lambda m: target_dependency(m, None), out)
  used = sorted(set(re.findall(r'package: "(usd_[^"]+)"', out)))
  deps = "".join(f'    usd("{p}"),\n' for p in used)
  out = out.replace("  dependencies: [\n", "  dependencies: [\n" + deps, 1)
  return out + f'''
/// an openusd library package, from github or from a local folder of all of them
func usd(_ name: String) -> Package.Dependency
{{
  if let root = ProcessInfo.processInfo.environment["SWIFTUSD_PACKAGES"] {{
    return .package(path: "\\(root)/\\(name)")
  }}
  return .package(url: "{org}/\\(name).git", exact: "{version}")
}}
'''


def main():
  parser = argparse.ArgumentParser()
  parser.add_argument("output", nargs="?")
  parser.add_argument("--version", default="26.11.4")
  parser.add_argument("--org", default="https://github.com/wabiverse")
  parser.add_argument("--root", help="also write swift-usd's manifest, rewired onto the packages, to this path")
  parser.add_argument("--clean", action="store_true", help="empty each package's sources first so removed files go too")
  parser.add_argument("--list", action="store_true", help="print the package names and exit")
  parser.add_argument("--list-targets", action="store_true", help="print the targets that move out of swift-usd and exit")
  args = parser.parse_args()

  if args.list or args.list_targets:
    names = sorted(set(map(package_for, OPENUSD))) if args.list else OPENUSD
    print("\n".join(names))
    return
  if not args.output:
    parser.error("the output folder is required")

  manifest = read_manifest()
  blocks = target_blocks(manifest)
  externals = external_dependencies(manifest)
  helper_code = helpers(manifest)
  tbb_code = tbb_name(manifest)
  platforms = re.search(r"\n(  platforms: \[\n.*?\n  \],)", manifest, re.S).group(1)

  missing = [t for t in OPENUSD if t not in blocks]
  if missing:
    sys.exit(f"targets missing from Package.swift: {missing}")

  groups = {}
  for target in OPENUSD:
    groups.setdefault(package_for(target), []).append(target)

  os.makedirs(args.output, exist_ok=True)
  for package, targets in groups.items():
    # the hosted header targets come first so the library target is last
    targets.sort(key=lambda t: t not in HOSTED)
    out = os.path.join(args.output, package)
    if args.clean and os.path.exists(os.path.join(out, "Sources")):
      shutil.rmtree(os.path.join(out, "Sources"))
    os.makedirs(os.path.join(out, "Sources"), exist_ok=True)
    for target in targets:
      src = os.path.join(ROOT, "Sources", target)
      dst = os.path.join(out, "Sources", target)
      if os.path.exists(dst):
        shutil.rmtree(dst)
      shutil.copytree(src, dst, ignore=shutil.ignore_patterns(".DS_Store"))
    for name in ("LICENSE.txt", "NOTICE.txt"):
      shutil.copy(os.path.join(ROOT, name), out)
    with open(os.path.join(out, "Package.swift"), "w") as f:
      f.write(manifest_for(package, targets, blocks, externals, platforms, helper_code, tbb_code, args.version, args.org))
    with open(os.path.join(out, ".gitignore"), "w") as f:
      f.write("\n".join(IGNORED) + "\n")

  if args.root:
    with open(args.root, "w") as f:
      f.write(root_manifest(manifest, blocks, args.version, args.org))
    print(f"wrote the rewired swift-usd manifest to {args.root}")

  print(f"wrote {len(groups)} packages to {args.output}")
  for package, targets in sorted(groups.items()):
    print(f"  {package:28} {product_for(targets[-1]):24} {' '.join(targets)}")


if __name__ == "__main__":
  main()
