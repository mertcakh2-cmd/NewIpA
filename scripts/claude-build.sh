#!/usr/bin/env bash
# Run from Termux: push, wait for GitHub's Mac, download the .ipa.
set -euo pipefail
cd "$(dirname "$0")/.."
git push
gh workflow run build.yml --ref main
sleep 10
id=$(gh run list --workflow=build.yml --event=workflow_dispatch --limit 1 --json databaseId -q '.[0].databaseId')
gh run watch "$id" --exit-status
out="$HOME/storage/downloads"
[ -d "$out" ] || out="dist"
gh run download "$id" -n MyApp-ipa -D "$out/MyApp-$id"
echo "Saved to $out/MyApp-$id"
