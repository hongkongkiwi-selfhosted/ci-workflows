#!/bin/sh
# Run a command in every sibling git repository under a root directory.
# Usage: foreach-repo.sh <root> <command...>
set -eu
root="${1:?usage: foreach-repo.sh <root> <command...>}"
shift
[ "$#" -gt 0 ] || { echo "usage: foreach-repo.sh <root> <command...>" >&2; exit 2; }
find "$root" -mindepth 2 -maxdepth 2 -name .git -type d | LC_ALL=C sort | while read -r gitdir; do
    repo="$(dirname "$gitdir")"
    printf '==> %s\n' "${repo##*/}"
    ( cd "$repo" && "$@" )
done
