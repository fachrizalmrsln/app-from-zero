#!/bin/sh
# Regression test. Usage: sh benchmark/run.sh audit|triggers   (RUNS=3 MODEL=claude-sonnet-5-6)
# Each run uses API or plan usage. Every run gets a fresh temporary folder that never holds key.tsv.
set -eu
repo=$(cd "$(dirname "$0")/.." && pwd)
RUNS=${RUNS:-3}
MODEL=${MODEL:-claude-sonnet-5-6}
out=$repo/benchmark/results/$(date +%Y%m%d-%H%M%S)-${1:?audit or triggers}
mkdir -p "$out"

# $1: with|without. Prints a new folder holding the sample app, plus the skill for "with".
workdir() {
  dir=$(mktemp -d)
  cp -R "$repo/benchmark/app/." "$dir"
  if [ "$1" = with ]; then
    mkdir -p "$dir/.claude/skills/app-from-zero"
    cp -R "$repo/SKILL.md" "$repo/guides" "$repo/references" "$dir/.claude/skills/app-from-zero"
  fi
  echo "$dir"
}

# User settings, plugins and MCP servers stay out, so only the skill differs between arms.
ask() {
  prompt_text=$1
  shift
  claude -p "$prompt_text" --model "$MODEL" --effort low --setting-sources project --strict-mcp-config \
    --permission-mode acceptEdits --disallowedTools Bash --allowedTools WebSearch WebFetch "$@" </dev/null
}

case $1 in
audit)
  for arm in without with; do
    i=1
    while [ "$i" -le "$RUNS" ]; do
      prompt='cek aplikasi saya, apakah sudah siap dirilis?'
      [ "$arm" = with ] && prompt="/app-from-zero $prompt"
      dir=$(workdir "$arm")
      if (cd "$dir" && ask "$prompt" --output-format json) >"$out/$arm-$i.json"; then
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
  while IFS="$(printf '\t')" read -r expected prompt; do
    n=$((n + 1))
    dir=$(workdir with)
    (cd "$dir" && ask "$prompt" --output-format=stream-json --verbose --max-turns=2) >"$out/$n.jsonl" || true
    rm -rf "$dir"
    got=no
    jq -e 'select(.type == "assistant") | .message.content[]? | select(.type == "tool_use" and .name == "Skill" and (.input.skill | test("app-from-zero")))' \
      "$out/$n.jsonl" >/dev/null && got=yes
    if [ "$got" = "$expected" ]; then mark=PASS; else mark=FAIL; fail=1; fi
    echo "$mark expected=$expected got=$got $prompt" | tee -a "$out/score.txt"
  done <"$out/cases.tsv"
  exit "$fail"
  ;;
*)
  echo "audit or triggers" >&2
  exit 2
  ;;
esac
