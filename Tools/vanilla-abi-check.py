#!/usr/bin/env python3
# compares a swift-usd build against a vanilla openusd install, symbol for symbol
#
#   libraries  every strong symbol each vanilla libusd_<lib>.dylib exports that our objects lack
#   plugins    every libusd symbol each vanilla plugin binds to that our objects lack, which is
#              exactly what dyld would refuse when loading that plugin against our libraries
#
# usage: Tools/vanilla-abi-check.py [--vanilla ~/wabi/OpenUSDBuild] [--objects <swift-usd.build/Release>] [--list]

import argparse
import collections
import os
import re
import subprocess

NAMES = {"boost": "PxrBoost", "python": "PxrPython", "hdsi": "HdSi", "hdar": "HdAr", "usdIrImaging": "UsdIRImaging", "hioAvif": "HioAVIF", "hioOiio": "HioOIIO"}


def target(lib):
  return NAMES.get(lib, lib[0].upper() + lib[1:])


def objects(root, lib):
  folder = os.path.join(root, f"{target(lib)}-t.build/Objects-normal/arm64")
  if not os.path.isdir(folder):
    return None
  return [os.path.join(folder, o) for o in os.listdir(folder) if o.endswith(".o")]


def nm(args):
  return subprocess.run(["nm"] + args, capture_output=True, text=True).stdout


def strong_exports(args):
  found = set()
  for line in nm(["-gUm"] + args).splitlines():
    if "weak" in line:
      continue
    match = re.search(r"external (?:\[[^\]]*\] )*(\S+)", line)
    if match and ("(__TEXT" in line or "(__DATA" in line):
      found.add(match.group(1))
  return found


def all_exports(args):
  return {l.strip() for l in nm(["-gUj"] + args).splitlines() if l.strip() and not l.endswith(":")}


def demangle(symbols):
  out = subprocess.run(["c++filt"], input="\n".join(symbols), capture_output=True, text=True).stdout
  return [l.replace("pxrInternal_v0_26_11__pxrReserved__::", "") for l in out.splitlines()]


def cause(name):
  if re.search(r"Py|python|boost|ScriptModuleLoader|Vt_WrapArray|BufferProtocol", name):
    return "python"
  if re.search(r"tbb::interface|tbb::internal|WorkImpl_TaskGraph|WorkTaskGraph::RunLists", name):
    return "tbb2020"
  if re.search(r"MaterialX_v", name):
    return "materialx version"
  if re.search(r"OpenSubdiv::v", name):
    return "opensubdiv version"
  return "other"


def libraries(vanilla, root, show):
  lib_dir = os.path.join(vanilla, "lib")
  causes = collections.Counter()
  print("libraries")
  for f in sorted(os.listdir(lib_dir)):
    match = re.match(r"libusd_(\w+)\.dylib$", f)
    if not match:
      continue
    lib = match.group(1)
    objs = objects(root, lib)
    if objs is None:
      print(f"  {lib:24} no target")
      continue
    missing = sorted(strong_exports([os.path.join(lib_dir, f)]) - strong_exports(objs))
    names = demangle(missing)
    by = collections.Counter(map(cause, names))
    causes.update(by)
    if missing:
      print(f"  {lib:24} missing {len(missing):4}  {dict(by)}")
      if show:
        for n in names:
          print(f"      {n[:160]}")
  print(f"  total by cause {dict(causes)}")


def plugins(vanilla, root, show):
  plug_dir = os.path.join(vanilla, "plugin/usd")
  cache = {}
  print("plugins")
  for f in sorted(os.listdir(plug_dir)):
    if not f.endswith(".dylib"):
      continue
    missing = collections.defaultdict(list)
    others = set()
    total = 0
    for line in nm(["-mu", os.path.join(plug_dir, f)]).splitlines():
      match = re.search(r"external (\S+) \(from (\S+)\)", line)
      if not match:
        continue
      symbol, image = match.groups()
      lib = re.match(r"libusd_(\w+)$", image)
      if not lib:
        others.add(image)
        continue
      total += 1
      if lib.group(1) not in cache:
        objs = objects(root, lib.group(1))
        cache[lib.group(1)] = all_exports(objs) if objs else None
      exports = cache[lib.group(1)]
      if exports is None or symbol not in exports:
        missing[image if exports is not None else image + " (no library)"].append(symbol)
    count = sum(map(len, missing.values()))
    print(f"  {f:22} {total:4} usd imports, {count} unresolved {dict((k, len(v)) for k, v in missing.items())}")
    print(f"  {'':22} also links {', '.join(sorted(others))}")
    if show:
      for image, symbols in missing.items():
        for n in demangle(symbols):
          print(f"      {image} {n[:150]}")


def main():
  parser = argparse.ArgumentParser()
  parser.add_argument("--vanilla", default=os.path.expanduser("~/wabi/OpenUSDBuild"))
  parser.add_argument("--objects", default=os.path.expanduser(
    "~/wabi/Akari/.build/out/Intermediates.noindex/swift-usd.build/Release"))
  parser.add_argument("--list", action="store_true", help="print every missing symbol")
  args = parser.parse_args()
  libraries(args.vanilla, args.objects, args.list)
  plugins(args.vanilla, args.objects, args.list)


if __name__ == "__main__":
  main()
