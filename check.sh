#!/bin/sh
# Structure check for the app-from-zero skill. Run: sh check.sh
cd "$(dirname "$0")" || exit 1
fail=0
err() { echo "FAIL: $1"; fail=1; }

topics="unused-code performance network animation app-size security architecture store-compliance accessibility stability testing localization dependencies"

if [ -f SKILL.md ]; then
  # frontmatter: lines between a leading --- and the next ---
  fm=$(awk 'NR==1 { if ($0 != "---") exit; next } $0 == "---" { closed=1; exit } { buf = buf $0 "\n" } END { if (closed) printf "%s", buf }' SKILL.md)
  [ -n "$fm" ] || err "SKILL.md: frontmatter block missing"
  printf '%s\n' "$fm" | grep -qx 'name: app-from-zero' || err "SKILL.md: frontmatter 'name: app-from-zero' missing"
  desc=$(printf '%s\n' "$fm" | sed -n 's/^description: *//p')
  case $desc in
    '>'|'|'|'>'[+-]|'|'[+-])
      # block scalar: the value is the indented lines that follow
      desc=$(printf '%s\n' "$fm" | awk '/^description:/ { on=1; next } on && /^[^ \t]/ { exit } on { sub(/^[ \t]+/, ""); if ($0 != "") print }') ;;
    \"*|\'*)
      desc=${desc#?}; desc=${desc%?} ;;
    '#'*|'['*|'{'*|'&'*|'*'*|'!'*|'%'*|'@'*|'`'*)
      err "SKILL.md: unquoted 'description' starts with a YAML indicator" ;;
    *': '*|*:)
      err "SKILL.md: unquoted 'description' contains ': ' (invalid YAML)" ;;
  esac
  [ -n "$desc" ] || err "SKILL.md: frontmatter 'description' missing or empty"
  [ "${#desc}" -le 1024 ] || err "SKILL.md: 'description' longer than 1024 characters"
else
  err "SKILL.md missing"
fi

for t in $topics; do
  f="references/$t.md"
  grep -qF "\`$f\`" references/audit.md 2>/dev/null || err "references/audit.md: does not mention $f"
  if [ -f "$f" ]; then
    for p in Android iOS; do
      if grep -qx "## $p" "$f"; then
        awk -v h="## $p" '$0 == h { on=1; next } /^## / { on=0 } on && !/^#/ && NF { found=1 } END { exit !found }' "$f" ||
          err "$f: section '## $p' is empty"
      else
        err "$f: heading '## $p' missing"
      fi
    done
  else
    err "$f missing"
  fi
done

for f in references/audit.md references/legal.md references/glossary.md guides/look-and-feel.md; do
  [ -f "$f" ] || err "$f missing"
  grep -qF "\`$f\`" SKILL.md 2>/dev/null || err "SKILL.md: does not mention $f"
done

for g in idea setup build release maintain design-android design-ios; do
  f="guides/$g.md"
  grep -qF "\`$f\`" SKILL.md 2>/dev/null || err "SKILL.md: does not mention $f"
  [ -f "$f" ] || { err "$f missing"; continue; }
  case $g in
    design-*) heads="Principles,Checklist,Sources" ;;
    *) heads="When,Steps,Done when" ;;
  esac
  IFS=,
  for h in $heads; do grep -qx "## $h" "$f" || err "$f: heading '## $h' missing"; done
  unset IFS
done

python3 benchmark/score.py --selftest >/dev/null || err "benchmark/key.tsv does not match the sample app"

[ "$fail" -eq 0 ] && echo "OK"
exit "$fail"
