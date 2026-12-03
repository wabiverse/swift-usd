#!/usr/bin/env python3
# makes every vanilla openusd include path work against swift-usd
#
#   Tools/vanilla-headers.py [--vanilla ~/wabi/OpenUSD]
#
# swift-usd keeps each library's headers under its target (Tf/token.h), vanilla spells them by
# their place in the openusd tree (pxr/base/tf/token.h), so this writes a one line header at each
# vanilla path that forwards to the swift-usd one, inside the library's own target so each split
# package ships the same include paths a vanilla install of that library does
#
# swiftpm only infers a module for a single header folder, so a target with an umbrella header
# gets an include/module.modulemap that keeps its module exactly as it was

import argparse
import importlib.util
import os
import re
import shutil

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SOURCES = os.path.join(ROOT, "Sources")

HEADER = (".h", ".hpp")

# folders under pxr/ that are not libraries of their own
SKIP = {"external", "testenv", "wrapGenerator"}


def split_packages():
  spec = importlib.util.spec_from_file_location("split", os.path.join(ROOT, "Tools", "split-packages.py"))
  module = importlib.util.module_from_spec(spec)
  spec.loader.exec_module(module)
  return module


def exists(path):
  """isfile that tells Ar.h from ar.h on case insensitive disks"""
  folder, name = os.path.split(path)
  return os.path.isdir(folder) and name in os.listdir(folder)


def counterpart(target, library, relative):
  """the swift-usd header for vanilla's pxr/<group>/<lib>/<relative>, or None"""
  base = os.path.join(SOURCES, target, "include", target)
  candidate = os.path.join(base, relative)
  if exists(candidate):
    return f"{target}/{relative}"
  # a few headers were renamed to keep apart from their umbrella header on case insensitive disks
  stem, ext = os.path.splitext(relative)
  folder = os.path.dirname(candidate)
  if os.path.isdir(folder):
    wanted = (os.path.basename(stem) + "Impl" + ext).lower()
    for name in os.listdir(folder):
      if name.lower() == wanted:
        return f"{target}/{os.path.join(os.path.dirname(relative), name)}"
  # pegtl's own pegtl folder is one level up in swift-usd
  if relative.startswith(library + "/") and exists(os.path.join(base, relative[len(library) + 1:])):
    return f"{target}/{relative[len(library) + 1:]}"
  # a backend folder like work's workTBB is flattened, its impl.h kept apart as implTBB.h
  inner = os.path.dirname(relative)
  if inner and inner.startswith(library) and not inner.endswith("Test"):
    suffix = re.sub(r"^[a-z]+", "", os.path.basename(inner))
    for name in (os.path.basename(stem) + suffix + ext, os.path.basename(relative)):
      if suffix and name == os.path.basename(relative) and exists(os.path.join(base, os.path.basename(stem) + suffix + ext)):
        continue
      if exists(os.path.join(base, name)):
        return f"{target}/{name}"
  return None


def forwarder(vanilla, swift):
  guard = "PXR_VANILLA_" + re.sub(r"\W", "_", vanilla).upper()
  return f"#ifndef {guard}\n#define {guard}\n\n#include \"{swift}\"\n\n#endif\n"


def main():
  parser = argparse.ArgumentParser()
  parser.add_argument("--vanilla", default=os.path.expanduser("~/wabi/OpenUSD"))
  args = parser.parse_args()

  split = split_packages()
  # pxr, boost and python already keep their headers at vanilla paths
  own = {"pxr", "PxrBoost", "PxrPython"}
  by_vanilla = {split.vanilla_name(t): t for t in split.OPENUSD if t not in own}

  # start clean
  for target in by_vanilla.values():
    shutil.rmtree(os.path.join(SOURCES, target, "include", "pxr"), ignore_errors=True)

  written, missing = 0, {}
  pxr = os.path.join(args.vanilla, "pxr")
  for folder, dirs, files in os.walk(pxr):
    dirs[:] = [d for d in dirs if d not in SKIP and d not in ("testenv", "wrapGenerator")]
    relative_folder = os.path.relpath(folder, pxr)
    parts = relative_folder.split(os.sep)
    # libraries sit at pxr/<group>/<library> or pxr/<group>/plugin/<library>
    library = 2 if len(parts) > 2 and parts[1] in ("plugin", "bin") else 1
    if len(parts) <= library or parts[library] not in by_vanilla:
      continue
    target = by_vanilla[parts[library]]
    for name in files:
      if not name.endswith(HEADER) or name.startswith("wrap") or name.startswith("module"):
        continue
      inside = os.path.join(*parts[library + 1:], name) if library + 1 < len(parts) else name
      swift = counterpart(target, parts[library], inside)
      vanilla = os.path.join("pxr", relative_folder, name)
      if swift is None:
        missing.setdefault(target, []).append(inside)
        continue
      destination = os.path.join(SOURCES, target, "include", vanilla)
      os.makedirs(os.path.dirname(destination), exist_ok=True)
      with open(destination, "w") as f:
        f.write(forwarder(vanilla, swift))
      written += 1

  for target in by_vanilla.values():
    include = os.path.join(SOURCES, target, "include")
    modulemap = os.path.join(include, "module.modulemap")
    if os.path.isdir(os.path.join(include, "pxr")) and os.path.isfile(os.path.join(include, target, target + ".h")):
      with open(modulemap, "w") as f:
        f.write(f'module {target} {{\n  umbrella header "{target}/{target}.h"\n  export *\n}}\n')
    elif os.path.isfile(modulemap):
      os.remove(modulemap)

  print(f"{written} vanilla include paths now resolve")
  for target, names in sorted(missing.items()):
    print(f"  {target}: {len(names)} vanilla headers have no swift-usd counterpart, {', '.join(sorted(names)[:6])}")


if __name__ == "__main__":
  main()
