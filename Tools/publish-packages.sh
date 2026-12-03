#!/usr/bin/env bash
# publishes every openusd library as its own swiftpm package and rewires swift-usd onto them
#
#   Tools/publish-packages.sh [--version 26.11.4] [--org wabiverse] [--out ../swift-usd-packages] [--push] [--apply-root]
#
# with no flags it only prepares, each package becomes a local git repo with one commit tagged v<version>
# --push        creates any missing github repos under the org and pushes main and the tag
# --apply-root  swaps swift-usd's manifest for the rewired one and removes the moved sources from it,
#               commits that and tags swift-usd itself, pushed too when --push is given
#
# to build kraken against the split before anything is pushed
#   Tools/build-kraken-split.sh

set -euo pipefail

version="26.11.4"
org="wabiverse"
root="$(cd "$(dirname "$0")/.." && pwd)"
out="$(dirname "$root")/swift-usd-packages"
push=0
apply_root=0

while [ $# -gt 0 ]; do
  case "$1" in
    --version) version="$2"; shift 2 ;;
    --org) org="$2"; shift 2 ;;
    --out) out="$2"; shift 2 ;;
    --push) push=1; shift ;;
    --apply-root) apply_root=1; shift ;;
    *) echo "unknown option $1" >&2; exit 1 ;;
  esac
done

tag="v$version"
message="OpenUSD $version"

if [ "$push" = 1 ]; then
  command -v gh >/dev/null || { echo "gh is needed to create the repos" >&2; exit 1; }
  gh auth status >/dev/null 2>&1 || { echo "run gh auth login first" >&2; exit 1; }
fi

# a package already published keeps its history, so start from a clone of it
mkdir -p "$out"
for name in $(python3 "$root/Tools/split-packages.py" --list); do
  dir="$out/$name"
  if [ ! -d "$dir/.git" ] && [ "$push" = 1 ] && gh repo view "$org/$name" >/dev/null 2>&1; then
    rm -rf "$dir"
    git clone --quiet "https://github.com/$org/$name.git" "$dir"
  fi
done

# the generator rewrites each package's manifest and sources in place, leaving .git alone
python3 "$root/Tools/split-packages.py" "$out" --version "$version" --org "https://github.com/$org" \
  --root "$out/swift-usd.Package.swift" --clean

for dir in "$out"/usd_*/; do
  name="$(basename "$dir")"
  cd "$dir"

  [ -d .git ] || git init --quiet --initial-branch=main
  git add --all
  if git diff --cached --quiet && git rev-parse --verify --quiet HEAD >/dev/null; then
    echo "$name unchanged"
  else
    git commit --quiet -m "$message"
    echo "$name committed"
  fi

  if git rev-parse --verify --quiet "refs/tags/$tag" >/dev/null; then
    [ "$(git rev-parse "$tag^{commit}")" = "$(git rev-parse HEAD)" ] || {
      echo "$name already has $tag on another commit, bump --version" >&2; exit 1; }
  else
    git tag -a "$tag" -m "$message"
  fi

  if [ "$push" = 1 ]; then
    if ! gh repo view "$org/$name" >/dev/null 2>&1; then
      gh repo create "$org/$name" --public --description "OpenUSD's $name library as a swift package"
    fi
    git remote get-url origin >/dev/null 2>&1 || git remote add origin "https://github.com/$org/$name.git"
    git push --quiet origin main "refs/tags/$tag"
    echo "$name pushed"
  fi
done

if [ "$apply_root" = 1 ]; then
  cd "$root"
  moved="$(python3 Tools/split-packages.py --list-targets)"
  cp "$out/swift-usd.Package.swift" Package.swift
  for target in $moved; do
    if [ -e "Sources/$target" ]; then git rm -r --quiet "Sources/$target"; fi
  done
  git add Package.swift
  git commit --quiet -m "Depend on the per library OpenUSD $version packages"
  git tag -a "$tag" -m "Depend on the per library OpenUSD $version packages"
  echo "swift-usd rewired and tagged $tag"
  if [ "$push" = 1 ]; then
    git push --quiet origin HEAD "refs/tags/$tag"
    echo "swift-usd pushed"
  fi
fi

echo
echo "packages are in $out"
[ "$push" = 1 ] || echo "nothing was pushed, rerun with --push to publish"
