#!/bin/sh

# copy rules into repo
cp /etc/opensnitchd/rules/*.json .

# tidy json indentation
for f in *.json; do
  if jq --indent 2 . "$f" > /tmp/rule.tmp; then
    sh -c 'cat /tmp/rule.tmp > "$1"' _ "$f"
  else
    echo "INVALID JSON, skipped: $f"
  fi
done
rm -f /tmp/rule.tmp
