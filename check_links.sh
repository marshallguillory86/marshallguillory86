#!/bin/sh
# Every web address in README.md must answer. Exits 1 and names each one that does not.
bad=0
for url in $(grep -oE 'https://[^) ]+' README.md | sort -u); do
  code=$(curl -sSL -o /dev/null -m 20 -w '%{http_code}' "$url")
  [ "$code" = 200 ] || { echo "$code $url"; bad=1; }
done
exit $bad
