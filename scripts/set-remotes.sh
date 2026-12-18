#!/bin/sh
# Rewrite origin remotes in sibling git repositories after an org rename.
# Usage: set-remotes.sh [root-dir]
set -eu
root="${1:-..}"
old="${OLD_ORG:-hongkongkiwi-opnsense}"
new="${NEW_ORG:-hongkongkiwi-selfhosted}"
find "$root" -mindepth 2 -maxdepth 2 -name .git -type d | LC_ALL=C sort | while read -r gitdir; do
    repo="$(dirname "$gitdir")"
    url="$(git -C "$repo" remote get-url origin 2>/dev/null || true)"
    [ -n "$url" ] || continue
    updated="$(printf '%s' "$url" | sed "s/${old}/${new}/g")"
    if [ "$updated" != "$url" ]; then
        git -C "$repo" remote set-url origin "$updated"
        printf '%s: %s\n' "${repo##*/}" "$updated"
    fi
done
