#!/usr/bin/env bash
# Bump every app in modules/desktop/craft-apps/apps.json to its latest GitHub release
# (github.com/storytold/<name>, pre-releases skipped), with the new checksum.
#
#   scripts/update-craft-apps.sh            update the repo's apps.json
#   scripts/update-craft-apps.sh FILE.json  update another file (for testing)
#
# Needs curl, jq and nix. Set GITHUB_TOKEN to avoid GitHub's 60-requests/hour anonymous limit.
set -euo pipefail

json="${1:-$(git -C "$(dirname "$0")" rev-parse --show-toplevel)/modules/desktop/craft-apps/apps.json}"
auth=()
[[ -n "${GITHUB_TOKEN:-}" ]] && auth=(-H "Authorization: Bearer $GITHUB_TOKEN")

changed=0
for name in $(jq -r 'keys[]' "$json"); do
  current=$(jq -r --arg n "$name" '.[$n].version' "$json")

  tag=$(curl -fsSL "${auth[@]}" -H "Accept: application/vnd.github+json" \
    "https://api.github.com/repos/storytold/$name/releases/latest" | jq -r '.tag_name')
  latest="${tag#v}"

  if [[ -z "$latest" || "$latest" == "null" ]]; then
    echo "$name: couldn't read the latest release, keeping $current" >&2
    continue
  fi
  if [[ "$latest" == "$current" ]]; then
    echo "$name: $current (up to date)"
    continue
  fi

  url="https://github.com/storytold/$name/releases/download/$tag/$name-$latest-linux-x86_64.tar.gz"
  if ! base32=$(nix-prefetch-url --type sha256 "$url" 2>/dev/null); then
    echo "$name: $latest has no Linux x86_64 tarball, keeping $current" >&2
    continue
  fi
  hash=$(nix hash convert --hash-algo sha256 --to sri "$base32")

  tmp=$(mktemp)
  jq --arg n "$name" --arg v "$latest" --arg h "$hash" \
    '.[$n].version = $v | .[$n].hash = $h' "$json" >"$tmp"
  mv "$tmp" "$json"
  echo "$name: $current -> $latest"
  changed=1
done

[[ $changed == 1 ]] && echo "apps.json updated." || echo "All Craft Apps are up to date."
