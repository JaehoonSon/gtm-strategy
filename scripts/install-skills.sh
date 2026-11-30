#!/usr/bin/env bash
# Install this repo's skills into another tool's skills folder.
#
# By default each skill is symlinked, so a `git pull` here updates every tool
# that uses them. Use --copy for tools that don't follow symlinks.
#
# Usage:
#   scripts/install-skills.sh <target-skills-dir> [--copy] [--force]
#
# Example:
#   scripts/install-skills.sh ~/.claude/skills
set -euo pipefail

usage() {
  echo "Usage: $0 <target-skills-dir> [--copy] [--force]" >&2
  exit 1
}

[ $# -ge 1 ] || usage
target="$1"; shift
mode="link"
force=0
for arg in "$@"; do
  case "$arg" in
    --copy) mode="copy" ;;
    --force) force=1 ;;
    *) usage ;;
  esac
done

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
mkdir -p "$target"

for skill in "$repo_root"/skills/*/; do
  name="$(basename "$skill")"
  [ -f "$skill/SKILL.md" ] || continue
  dest="$target/$name"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ "$force" -eq 1 ]; then
      rm -rf "$dest"
    else
      echo "skip  $name (already exists at $dest; use --force to replace)"
      continue
    fi
  fi

  if [ "$mode" = "copy" ]; then
    cp -R "$skill" "$dest"
    echo "copy  $name -> $dest"
  else
    ln -s "${skill%/}" "$dest"
    echo "link  $name  ($dest -> ${skill%/})"
  fi
done
