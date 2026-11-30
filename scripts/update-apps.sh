#!/usr/bin/env bash
# Bump every pinned app (installed from GitHub releases, not nixpkgs) to its latest release
# (pre-releases skipped), with the new checksum. Each app is an entry in one of the JSON files
# below:  "name": { "version", "hash", "repo"?, "asset"? }
#   repo   GitHub repo, default "storytold/<name>" (the Craft Apps)
#   asset  release file name, {version} is replaced; default "<name>-{version}-linux-x86_64.tar.gz"
# On any problem (no release, missing file) an app keeps its current version.
#
#   scripts/update-apps.sh                 update all the repo's JSON files
#   scripts/update-apps.sh FILE.json ...   update other files (for testing)
#
# Needs curl, jq and nix. Set GITHUB_TOKEN to avoid GitHub's 60-requests/hour anonymous limit.
set -euo pipefail

root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
files=("$@")
[[ ${#files[@]} -eq 0 ]] && files=(
  "$root/modules/desktop/craft-apps/apps.json"
  "$root/modules/desktop/helium/app.json"
  "$root/modules/development/obscura/app.json"
)

auth=()
[[ -n "${GITHUB_TOKEN:-}" ]] && auth=(-H "Authorization: Bearer $GITHUB_TOKEN")

changed=0
for json in "${files[@]}"; do
  for name in $(jq -r 'keys[]' "$json"); do
    current=$(jq -r --arg n "$name" '.[$n].version' "$json")
    repo=$(jq -r --arg n "$name" '.[$n].repo // "storytold/\($n)"' "$json")
    asset=$(jq -r --arg n "$name" '.[$n].asset // "\($n)-{version}-linux-x86_64.tar.gz"' "$json")

    tag=$(curl -fsSL "${auth[@]}" -H "Accept: application/vnd.github+json" \
      "https://api.github.com/repos/$repo/releases/latest" | jq -r '.tag_name') || tag=""
    latest="${tag#v}"

    if [[ -z "$latest" || "$latest" == "null" ]]; then
      echo "$name: couldn't read the latest release of $repo, keeping $current" >&2
      continue
    fi
    if [[ "$latest" == "$current" ]]; then
      echo "$name: $current (up to date)"
      continue
    fi

    url="https://github.com/$repo/releases/download/$tag/${asset//\{version\}/$latest}"
    if ! base32=$(nix-prefetch-url --type sha256 "$url" 2>/dev/null); then
      echo "$name: $latest has no ${asset//\{version\}/$latest}, keeping $current" >&2
      continue
    fi
    hash=$(nix hash convert --hash-algo sha256 --to sri "$base32")

    tmp=$(mktemp)
    jq --arg n "$name" --arg v "$latest" --arg h "$hash" \
      '.[$n].version = $v | .[$n].hash = $h' "$json" >"$tmp"
    mv "$tmp" "$json"
    chmod 644 "$json"
    echo "$name: $current -> $latest"
    changed=1
  done
done

[[ $changed == 1 ]] && echo "Apps updated." || echo "All pinned apps are up to date."
