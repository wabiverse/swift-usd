#!/usr/bin/env bash
# commits, tags and pushes every package swift-usd's vanilla openusd build needs, in dependency order
#
#   Tools/release-all.sh [--dry-run] [--verify] [--yes]
#
# --dry-run  shows what each repo would commit and tag, changes nothing
# --verify   builds kraken against the split openusd packages first and stops if that fails, before anything is pushed
# --yes      skips the confirmation prompt
#
# every step can run again safely, a repo with nothing new is not committed and an existing tag is kept

set -euo pipefail

# swiftpm opens every openusd package at once, more files than the 256 a mac shell allows by default
ulimit -Sn 10240 2>/dev/null || true

WABI="${WABI:-$HOME/wabi}"
USD_VERSION="26.11.7"
ORG="wabiverse"

dry=0
verify=0
yes=0
for arg in "$@"; do
  case "$arg" in
    --dry-run) dry=1 ;;
    --verify) verify=1 ;;
    --yes) yes=1 ;;
    *) echo "unknown option $arg" >&2; exit 1 ;;
  esac
done

# repo, tag, commit message, tag message, an empty tag only commits
# in dependency order, each one asks for every tag released before it
# everything that reaches onetbb moves together, its library is now named tbb.12 like onetbb's own build
RELEASES=(
  "imgui|v1.92.3|Name the Windows libraries glfw calls|Fix Windows builds"
  "MetaversePythonFramework|v3.11.9|Fix the Python product on Linux and Windows|Fix Linux and Windows"
  "MetaMicrosoftSTL|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaDEFLATE|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaLZ4|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaLZMA2|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaZStandard|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaDraco|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaPMC|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaImath|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaOneTBB|v2.0.2|Export oneTBB's API from tbb12.dll|Fix Windows builds"
  "MetaTBB|v1.1.1|Link statically on Windows|Fix Windows builds"
  "MetaBlosc|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaTIFF|v1.0.2|Configure for Windows|Fix Windows builds"
  "MetaOpenEXR|v1.0.1|Export OpenEXR's API on Windows|Fix Windows builds"
  "MetaMiniZip|v1.0.1|Use zlib from a package on Windows|Fix Windows builds"
  "MetaOpenTimelineIO|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaOpenImageIO_Util|v1.0.2|Link statically on Windows|Fix Windows builds"
  "MetaAlembic|v1.0.1|Link statically on Windows|Fix Windows builds"
  "MetaOpenVDB|v1.1.2|Export the assert function on Windows|Fix Windows builds"
  "MetaOpenColorIO|v1.0.1|Name the Windows libraries it calls|Fix Windows builds"
  "MetaOpenImageIO|v1.1.1|Name the Windows libraries it calls|Fix Windows builds"
  "MetaMaterialX|v1.39.7|Link statically on Windows|Fix Windows builds"
  "MetaOpenSubdiv|v2.0.4|Keep windows.h from defining min and max|Fix Windows builds"
)

# each repo=version released so far, what every manifest after it is raised to
released=()

say() { printf '\n\033[1m%s\033[0m\n' "$*"; }

# tracked files whose name on disk differs only in letter case, a mac's git keeps the old name otherwise
# and a fresh checkout then has files the manifest no longer names
recased() {
  comm -23 \
    <(git -c core.quotepath=off ls-files | LC_ALL=C sort) \
    <(find . -name .git -prune -o -name .build -prune -o \( -type f -o -type l \) -print | sed 's#^\./##' | LC_ALL=C sort) \
    | while IFS= read -r file; do if [ -f "$file" ]; then printf '%s\n' "$file"; fi; done
}

release() {
  local repo="$1" tag="$2" message="$3" tag_message="$4"
  cd "$WABI/$repo"
  local branch
  branch="$(git rev-parse --abbrev-ref HEAD)"
  say "$repo ($branch)"
  [ ! -f Package.swift ] || require Package.swift
  [ ! -f Package.swift ] || pin Package.swift

  local renamed
  renamed="$(recased)"
  [ -z "$renamed" ] || echo "  $(echo "$renamed" | wc -l | tr -d ' ') files renamed in letter case only"

  if [ "$dry" = 1 ]; then
    echo "  $(git status --short | wc -l | tr -d ' ') changed files, commit \"$message\"${tag:+, tag $tag}"
    return
  fi

  [ -z "$renamed" ] || printf '%s\n' "$renamed" | git rm --quiet --cached --pathspec-from-file=-
  git add --all
  if git diff --cached --quiet; then
    echo "  nothing new to commit"
  else
    git commit --quiet -m "$message"
    echo "  committed"
  fi

  if [ -n "$tag" ]; then
    if git rev-parse --verify --quiet "refs/tags/$tag" >/dev/null; then
      [ "$(git rev-parse "$tag^{commit}")" = "$(git rev-parse HEAD)" ] || {
        echo "  $tag already exists on another commit, bump it in this script" >&2; exit 1; }
      echo "  $tag already tagged"
    else
      git tag -a "$tag" -m "$tag_message"
      echo "  tagged $tag"
    fi
    git push --quiet origin "$branch" "refs/tags/$tag"
  else
    git push --quiet origin "$branch"
  fi
  echo "  pushed"
}

# raises a manifest to every version released so far, a dry run only says which
require() {
  local manifest="$1" pair repo version
  for pair in ${released[@]+"${released[@]}"}; do
    repo="${pair%%=*}"
    version="${pair#*=}"
    grep -qE "/$repo(\.git)?\", from: \"" "$manifest" || continue
    grep -qE "/$repo(\.git)?\", from: \"$version\"" "$manifest" && continue
    echo "  asks for $repo $version"
    [ "$dry" = 1 ] || sed -i '' -E "s#(/$repo(\.git)?\", from: \")[^\"]+\"#\1$version\"#" "$manifest"
  done
}

# the usd_* packages ask for each other at one exact version, so they all move together
pin() {
  local manifest="$1"
  grep -qE '/\\\(name\)\.git", exact: "' "$manifest" || return 0
  grep -qE "/\\\\\(name\)\.git\", exact: \"$USD_VERSION\"" "$manifest" && return 0
  [ "$dry" = 0 ] || { echo "  asks for the usd_* packages at $USD_VERSION"; return 0; }
  sed -i '' -E "s#(/\\\\\(name\)\.git\", exact: \")[^\"]+\"#\1$USD_VERSION\"#" "$manifest"
}

# checks
command -v gh >/dev/null || { echo "gh is needed, brew install gh" >&2; exit 1; }
gh auth status >/dev/null 2>&1 || { echo "sign in to github first, gh auth login" >&2; exit 1; }
for entry in "${RELEASES[@]}"; do
  [ -d "$WABI/${entry%%|*}/.git" ] || { echo "$WABI/${entry%%|*} is not a git checkout" >&2; exit 1; }
done

say "this will commit, tag and push"
for entry in "${RELEASES[@]}"; do
  IFS='|' read -r repo tag _ _ <<< "$entry"
  echo "  $repo ${tag:-(commit only)}"
done
echo "  the usd_* packages and swift-usd v$USD_VERSION"
echo "  akari only has its local manifest updated and kraken rebuilt, it is never committed or pushed"
if [ "$dry" = 0 ] && [ "$yes" = 0 ]; then
  read -r -p "go ahead? [y/N] " answer
  [ "$answer" = "y" ] || [ "$answer" = "Y" ] || exit 0
fi

# kraken built against the split from these local checkouts, the same code every release below tags
if [ "$verify" = 1 ]; then
  say "building kraken against the split packages"
  if [ "$dry" = 1 ]; then
    echo "  Tools/build-kraken-split.sh"
  else
    "$WABI/swift-usd/Tools/build-kraken-split.sh"
  fi
fi

# the packages swift-usd depends on
for entry in "${RELEASES[@]}"; do
  IFS='|' read -r repo tag message tag_message <<< "$entry"
  release "$repo" "$tag" "$message" "$tag_message"
  [ -z "$tag" ] || released+=("$repo=${tag#v}")
done

# once swift-usd is rewired openusd itself lives in the usd_* repos, every one is tagged before swift-usd asks for it
if grep -q 'usd("usd_tf")' "$WABI/swift-usd/Package.swift"; then
  for dir in "$WABI"/swift-usd-packages/usd_*/; do
    release "swift-usd-packages/$(basename "$dir")" "v$USD_VERSION" "OpenUSD $USD_VERSION" "OpenUSD $USD_VERSION"
  done
  release swift-usd "v$USD_VERSION" "OpenUSD $USD_VERSION" "OpenUSD $USD_VERSION"
else
  release swift-usd "" "Vanilla OpenUSD compatibility" ""
  publish=(Tools/publish-packages.sh --version "$USD_VERSION" --org "$ORG" --out "$WABI/swift-usd-packages")

  # each openusd library becomes its own package, prepared locally first
  say "preparing the usd_* packages"
  if [ "$dry" = 1 ]; then echo "  ${publish[*]}"; else "${publish[@]}"; fi

  # the packages go up and swift-usd is rewired onto them and tagged
  say "publishing the usd_* packages and swift-usd v$USD_VERSION"
  if [ "$dry" = 1 ]; then echo "  ${publish[*]} --push --apply-root"; else "${publish[@]}" --push --apply-root; fi
fi
released+=("swift-usd=$USD_VERSION")

# akari follows, only its local manifest changes and it is never committed or pushed
# its temporary python dependency goes now that swift-usd declares it
say "akari (local only)"
cd "$WABI/Akari"
if [ "$dry" = 0 ]; then
  sed -i '' -e "/swift-usd's python comes from here/d" -e '/MetaversePythonFramework.git", from:/d' Package.swift
fi
require Package.swift
if [ "$dry" = 1 ]; then
  echo "  drops the temporary MetaversePythonFramework line, rebuilds kraken"
else
  pkill -x Kraken || true
  make bundle
fi

say "done"
