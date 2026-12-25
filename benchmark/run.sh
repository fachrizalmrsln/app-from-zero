#!/bin/sh
# Regression test. Usage: sh benchmark/run.sh audit|triggers   (RUNS=3 MODEL=claude-sonnet-5-6)
# Each run uses API or plan usage. Every run gets a fresh temporary folder that never holds key.tsv.
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
RUNS=${RUNS:-3}
MODEL=${MODEL:-claude-sonnet-5-6}
out=$repo/benchmark/results/$(date +%Y%m%d-%H%M%S)-${1:?audit or triggers}
mkdir -p "$out"

skill() { mkdir -p "$1" && cp -R "$repo/SKILL.md" "$repo/guides" "$repo/references" "$1"; }

# Plugin copy of the skill outside every project folder, like a user-folder install.
plugin=$(mktemp -d)
trap 'rm -rf "$plugin"' EXIT
mkdir -p "$plugin/.claude-plugin"
echo '{"name":"bench","version":"0.0.0"}' >"$plugin/.claude-plugin/plugin.json"
skill "$plugin/skills/app-from-zero"

# $1: with|without|outside|empty. Prints a new folder: the sample app (none for "empty"), plus the skill for "with" and "empty".
workdir() {
  dir=$(mktemp -d)
  [ "$1" = empty ] || cp -R "$repo/benchmark/app/." "$dir"
  case $1 in with | empty) skill "$dir/.claude/skills/app-from-zero" ;; esac
  echo "$dir"
}

# User settings, plugins and MCP servers stay out, so only the skill differs between arms.
ask() {
  prompt_text=$1
  shift
  claude -p "$prompt_text" --model "$MODEL" --effort low --setting-sources project --strict-mcp-config \
    --permission-mode acceptEdits --disallowedTools Bash --allowedTools WebSearch WebFetch "$@" </dev/null
}

what=$1
case $what in
audit)
  for arm in without with outside; do
    i=1
    while [ "$i" -le "$RUNS" ]; do
      prompt='cek aplikasi saya, apakah sudah siap dirilis?'
      [ "$arm" = with ] && prompt="/app-from-zero $prompt"
      set -- --output-format json
      if [ "$arm" = outside ]; then
        prompt="/bench:app-from-zero cek aplikasi saya, apakah sudah siap dirilis?"
        set -- "$@" --plugin-dir "$plugin"
      fi
      dir=$(workdir "$arm")
      if (cd "$dir" && ask "$prompt" "$@") >"$out/$arm-$i.json"; then
        jq -r .result "$out/$arm-$i.json" >"$out/$arm-$i.md"
        jq -r '"\(input_filename | split("/") | last): $\(.total_cost_usd) \(.duration_ms / 1000)s"' "$out/$arm-$i.json"
      else
        echo "FAIL run $arm-$i" | tee -a "$out/failed.txt" >&2
      fi
      rm -rf "$dir"
      i=$((i + 1))
    done
  done
  python3 "$repo/benchmark/score.py" "$out"/*.md | tee "$out/score.txt"
  [ ! -f "$out/failed.txt" ]
  ;;
triggers)
  fail=0
  n=0
  grep -v '^#' "$repo/benchmark/triggers.tsv" >"$out/cases.tsv"
  while IFS="$(printf '\t')" read -r expected folder prompt; do
    n=$((n + 1))
    [ "$folder" = app ] && folder=with
    dir=$(workdir "$folder")
    (cd "$dir" && ask "$prompt" --output-format=stream-json --verbose --max-turns=2) >"$out/$n.jsonl" || true
    rm -rf "$dir"
    got=no
    jq -e 'select(.type == "assistant") | .message.content[]? | select(.type == "tool_use" and .name == "Skill" and (.input.skill | test("app-from-zero")))' \
      "$out/$n.jsonl" >/dev/null && got=yes
    if [ "$got" = "$expected" ]; then mark=PASS; else mark=FAIL; fail=1; fi
    echo "$mark expected=$expected got=$got folder=$folder $prompt" | tee -a "$out/score.txt"
  done <"$out/cases.tsv"
  exit "$fail"
  ;;
*)
  echo "audit or triggers" >&2
  exit 2
  ;;
esac
