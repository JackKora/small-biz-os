#!/usr/bin/env bash
# Set up (or refresh) a private Small Business OS data repository.
set -euo pipefail

default_dir=$HOME/small-biz-os-data
marker=.small-biz-os

usage() { echo "Usage: ./install.sh [--data-dir PATH]"; }
die() { echo "Error: $1" >&2; exit 1; }

# Arguments
data=
while [ $# -gt 0 ]; do
  case "$1" in
    --data-dir)
      [ $# -ge 2 ] && [ -n "$2" ] || die "--data-dir requires a path"
      [ -z "$data" ] || die "--data-dir given more than once"
      data=$2
      shift 2
      ;;
    -h|--help) usage; exit 0 ;;
    *) usage >&2; die "unknown argument: $1" ;;
  esac
done

if [ -z "$data" ]; then
  [ -t 0 ] || die "non-interactive install requires --data-dir"
  read -r -p "Data directory [$default_dir]: " data
  data=${data:-$default_dir}
fi
case "$data" in
  "~") data=$HOME ;;
  "~/"*) data=$HOME/${data#\~/} ;;
esac
case "$data" in /*) ;; *) data=$PWD/$data ;; esac

# Checks
command -v git >/dev/null || die "git is required"
logic=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
router=$logic/templates/data/CLAUDE.md
[ -f "$router" ] || die "missing $router"

if [ -e "$data" ]; then
  [ -d "$data" ] || die "$data exists and is not a directory"
  data=$(cd "$data" && pwd -P)
  [ "$data" != "$HOME" ] || die "the data directory cannot be your home directory"
  if [ -n "$(ls -A "$data")" ] && [ ! -e "$data/$marker" ]; then
    die "$data is not empty and is not a Small Business OS data repository"
  fi
fi

if [ ! -d "$data/.git" ]; then
  parent=$(dirname "$data")
  while [ ! -d "$parent" ]; do parent=$(dirname "$parent"); done
  if git -C "$parent" rev-parse --git-dir >/dev/null 2>&1; then
    die "refusing to create a data repository inside another Git repository"
  fi
fi

# Install
umask 077
mkdir -p "$data/.claude"

# Link the router and the skills folder, so updates to this repository
# reach the data repository without rerunning the installer.
link() {
  if [ -L "$2" ]; then
    ln -sfn "$1" "$2"
  elif [ -e "$2" ]; then
    die "$2 exists and is not a symlink; move it aside and rerun"
  else
    ln -s "$1" "$2"
  fi
}
link "$router" "$data/CLAUDE.md"
link "$logic/skills" "$data/.claude/skills"

[ -d "$data/.git" ] || git init -q "$data"
touch "$data/$marker"
exclude=$data/.git/info/exclude
mkdir -p "$(dirname "$exclude")"
for entry in CLAUDE.md .claude/skills; do
  grep -qxF "$entry" "$exclude" 2>/dev/null || echo "$entry" >> "$exclude"
done

echo "Small Business OS is ready: $data"
