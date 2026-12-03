#!/usr/bin/env bash
set -euo pipefail
root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
work="$root/.benchmark-worktree"
sha=2c0d925a224a0a207cdd9669ffed5db911d19abd
if [[ ! -d "$work/.git" ]]; then
  git clone https://github.com/ag2ai/whowhen_pro.git "$work"
  git -C "$work" checkout --detach "$sha"
fi
[[ "$(git -C "$work" rev-parse HEAD)" == "$sha" ]] || { echo 'Unexpected upstream revision' >&2; exit 1; }
for dir in whowhen_eval configs scripts tests docs; do
  mkdir -p "$work/$dir"
  cp -R "$root/$dir/." "$work/$dir/"
done
cp "$root/requirements-experiment.lock" "$root/.env.example" "$work/"
exec bash "$work/scripts/run-judge-experiment.sh" "$@"
