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
USD_VERSION="26.11.8"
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
# a package whose dependency moves gets a new tag too, so every one asks for the latest
RELEASES=(
  "MetaOneTBB|v2.0.3|Add oneTBB's own include paths|tbb/tbb.h and oneapi/tbb.h work as they do in an oneTBB install"
  "MetaTBB|v1.1.2|Ask for MetaOneTBB 2.0.3|Ask for MetaOneTBB 2.0.3"
  "MetaOpenVDB|v1.1.3|Ask for MetaOneTBB 2.0.3|Ask for MetaOneTBB 2.0.3"
  "MetaOpenImageIO|v1.1.2|Ask for MetaOneTBB 2.0.3|Ask for MetaOneTBB 2.0.3"
  "MetaOpenImageIO_Util|v1.0.3|Ask for MetaOpenImageIO 1.1.2|Ask for MetaOpenImageIO 1.1.2"
  "MetaMaterialX|v1.39.8|Ask for MetaOpenImageIO 1.1.2|Ask for MetaOpenImageIO 1.1.2"
  "MetaOpenSubdiv|v2.0.5|Ask for MetaOneTBB 2.0.3|Ask for MetaOneTBB 2.0.3"
  "MetaversePythonFramework|v3.11.10|Find the standard library inside a swift-bundler app|Find the standard library inside a swift-bundler app"
  "MetaEmbree|v4.3.3|Embree 4.3.3|Embree 4.3.3"
  "MetaPySide|v6.10.3|PySide 6.10.3|PySide 6.10.3"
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

# a package that is not on github yet gets a repo there, its own history starts with this release
create() {
  local repo="$1" name
  name="$(basename "$repo")"
  cd "$WABI/$repo"
  [ ! -d .git ] || return 0

  say "$name is new"
  if [ "$dry" = 1 ]; then
    echo "  creates github.com/$ORG/$name"
    return
  fi
  gh repo view "$ORG/$name" >/dev/null 2>&1 \
    || gh repo create "$ORG/$name" --public --description "$name as a swift package"
  git init --quiet --initial-branch=main
  git remote add origin "git@github.com:$ORG/$name.git"
}

release() {
  local repo="$1" tag="$2" message="$3" tag_message="$4"
  create "$repo"
  cd "$WABI/$repo"
  if [ ! -d .git ]; then
    echo "  everything in it, tag $tag"
    return
  fi
  local branch
  branch="$(git symbolic-ref --short HEAD)"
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
  [ -f "$WABI/${entry%%|*}/Package.swift" ] || { echo "$WABI/${entry%%|*} has no package" >&2; exit 1; }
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
released+=("swift-usd=$USD_VERSION" "usd_hdStorm=$USD_VERSION" "usd_hdEmbree=$USD_VERSION")

# akari follows, only its local manifest changes and it is never committed or pushed
say "akari (local only)"
cd "$WABI/Akari"
require Package.swift
if [ "$dry" = 1 ]; then
  echo "  rebuilds kraken"
else
  pkill -x Kraken || true
  make bundle
fi

say "done"
