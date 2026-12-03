#!/usr/bin/env bash
# builds kraken against the per library openusd packages before any of them is published
#
#   Tools/build-kraken-split.sh [--work <folder>] [--run [scene.usda]]
#
# the packages are generated straight from this checkout, swift-usd is staged with its manifest
# rewired onto them, the local meta* checkouts are copied in, and a copy of akari asks for all of it,
# so nothing here is committed and neither this checkout, akari's nor any meta* checkout is changed
#
# every manifest has to name a local package by the same path, when one names it by url and another
# by path swiftpm lists every dependency chain that reaches it, which never finishes with this many packages
#
# --work  where the packages, the staged swift-usd and the akari copy go, kept between runs so a
#         rebuild is incremental, defaults to ../swift-usd-split-build
# --run   opens the built kraken beside any other running one, with a scene when one is given

set -euo pipefail

# swiftpm opens every openusd package at once, more files than the 256 a mac shell allows by default
ulimit -Sn 10240 2>/dev/null || true

root="$(cd "$(dirname "$0")/.." && pwd)"
WABI="${WABI:-$(dirname "$root")}"
work="$WABI/swift-usd-split-build"
run=0
scene=""

while [ $# -gt 0 ]; do
  case "$1" in
    --work) work="$2"; shift 2 ;;
    --run) run=1; shift; if [ $# -gt 0 ] && [ "${1#--}" = "$1" ]; then scene="$1"; shift; fi ;;
    *) echo "unknown option $1" >&2; exit 1 ;;
  esac
done

# the meta packages this work changed, used from their local checkouts instead of github
LOCAL="MetaOneTBB MetaTBB MetaOpenVDB MetaOpenImageIO MetaOpenSubdiv MetaMaterialX MetaversePythonFramework"

say() { printf '\n\033[1m%s\033[0m\n' "$*"; }

# the packages in a folder of checkouts that name a local package by url, left out once they are local too
naming_local() {
  local folder="$1" names manifest name
  names="swift-usd|$(echo "$local_packages" | tr ' ' '|')"
  for manifest in "$folder"/*/Package.swift; do
    [ -f "$manifest" ] || continue
    name="$(basename "$(dirname "$manifest")")"
    case " swift-usd $local_packages " in *" $name "*) continue ;; esac
    if grep -vE '^[[:space:]]*//' "$manifest" | grep -qE "github.com/wabiverse/($names)(\.git)?\""; then
      echo "$name"
    fi
  done
}

mkdir -p "$work"
packages="$work/packages"
staged="$work/swift-usd"
akari="$work/Akari"

say "generating the usd_* packages"
python3 "$root/Tools/split-packages.py" "$packages" --root "$work/swift-usd.Package.swift" --clean | tail -1

say "staging swift-usd on top of them"
rsync -a --delete --exclude .git --exclude .build --exclude .swiftpm --exclude Package.resolved "$root/" "$staged/"
cp "$work/swift-usd.Package.swift" "$staged/Package.swift"
for target in $(python3 "$root/Tools/split-packages.py" --list-targets); do
  rm -rf "$staged/Sources/$target"
done
# bundler.toml reads the commit from git, which the staged copy has none of
sed -i '' "s/\$(COMMIT_HASH)/$(git -C "$root" rev-parse HEAD)/g" "$staged/Bundler.toml"

say "copying the local meta packages"
meta="$work/meta"
mkdir -p "$meta"
for repo in $LOCAL; do
  rsync -a --delete --exclude .git --exclude .build --exclude .swiftpm --exclude Package.resolved "$WABI/$repo/" "$meta/$repo/"
done

# the released packages that name any of those come along from akari's checkouts, until none is left
local_packages="$LOCAL"
while more="$(naming_local "$WABI/Akari/.build/checkouts")" && [ -n "$more" ]; do
  for repo in $more; do
    echo "  $repo comes along, it names a local package"
    rsync -a --delete --exclude .git --exclude .build --exclude .swiftpm --exclude Package.resolved "$WABI/Akari/.build/checkouts/$repo/" "$meta/$repo/"
    chmod -R u+w "$meta/$repo"
    local_packages="$local_packages $repo"
  done
done

say "copying akari"
rsync -a --delete --exclude .git --exclude .build --exclude .swiftpm --exclude Package.resolved \
  --exclude Scenes --exclude Film "$WABI/Akari/" "$akari/"
# bundler.toml reads the commit from git, which the copy has none of
sed -i '' "s/\$(COMMIT_HASH)/$(git -C "$WABI/Akari" rev-parse HEAD)/g" "$akari/Bundler.toml"

# each local package becomes the same path in every manifest that names it
for manifest in "$akari/Package.swift" "$staged/Package.swift" "$packages"/*/Package.swift "$meta"/*/Package.swift; do
  sed -i '' -E "s#\.package\(url: \"https://github.com/wabiverse/swift-usd(\.git)?\", [^)]*\)#.package(path: \"$staged\")#g" "$manifest"
  for repo in $local_packages; do
    sed -i '' -E "s#\.package\(url: \"https://github.com/wabiverse/$repo(\.git)?\", [^)]*\)#.package(path: \"$meta/$repo\")#g" "$manifest"
  done
done

cd "$akari"
export SWIFTUSD_PACKAGES="$packages" SWIFT_COLLECTIVE_DYNAMIC_LIBRARIES=1 SWIFTUSD_BUILD_FROM_SOURCE=1

say "resolving"
swift package resolve

left="$(naming_local "$akari/.build/checkouts" | tr '\n' ' ')"
if [ -n "$left" ]; then
  echo "these name a local package by url, make bundle in akari once so they can be copied: $left" >&2
  exit 1
fi

# akari's own checkout carries a linkage fix for imgui that its next release will have
patched="$WABI/Akari/.build/checkouts/imgui/Package.swift"
if [ -f "$patched" ] && [ "$(git -C "$(dirname "$patched")" rev-parse HEAD)" = "$(git -C .build/checkouts/imgui rev-parse HEAD)" ]; then
  chmod u+w .build/checkouts/imgui/Package.swift
  cp "$patched" .build/checkouts/imgui/Package.swift
fi

say "building kraken"
swift-bundler bundle -c release Kraken

app="$akari/.build/bundler/apps/Kraken/Kraken.app"
say "built $app"

if [ "$run" = 1 ]; then
  if [ -n "$scene" ]; then
    open -n "$app" --args --usd "$scene"
  else
    open -n "$app"
  fi
fi
