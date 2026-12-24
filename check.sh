#!/bin/sh
# Structure check for the mobile-doctor skill. Run: sh check.sh
cd "$(dirname "$0")" || exit 1
fail=0
err() { echo "FAIL: $1"; fail=1; }

topics="unused-code performance network animation app-size security architecture store-compliance accessibility stability"

if [ -f SKILL.md ]; then
  # frontmatter: lines between a leading --- and the next ---
  fm=$(awk 'NR==1 { if ($0 != "---") exit; next } $0 == "---" { closed=1; exit } { buf = buf $0 "\n" } END { if (closed) printf "%s", buf }' SKILL.md)
  [ -n "$fm" ] || err "SKILL.md: frontmatter block missing"
  printf '%s\n' "$fm" | grep -qx 'name: mobile-doctor' || err "SKILL.md: frontmatter 'name: mobile-doctor' missing"
  desc=$(printf '%s\n' "$fm" | sed -n 's/^description: *//p')
  [ -n "$desc" ] || err "SKILL.md: frontmatter 'description' missing"
  [ "${#desc}" -le 1024 ] || err "SKILL.md: 'description' longer than 1024 characters"
else
  err "SKILL.md missing"
fi

for t in $topics; do
  f="references/$t.md"
  grep -qF "$f" SKILL.md 2>/dev/null || err "SKILL.md: does not mention $f"
  if [ -f "$f" ]; then
    grep -qx '## Android' "$f" || err "$f: heading '## Android' missing"
    grep -qx '## iOS' "$f" || err "$f: heading '## iOS' missing"
  else
    err "$f missing"
  fi
done

[ "$fail" -eq 0 ] && echo "OK"
exit "$fail"
