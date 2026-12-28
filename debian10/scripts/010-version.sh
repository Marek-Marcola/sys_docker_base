#!/bin/bash

if [[ "$1" == "-a" ]]; then
  DIRS="/usr/local /opt/local"
else
  DIRS="/version.d"
fi

for d in $DIRS; do
  if [[ -d $d ]]; then
    echo "version: [$d]"
    find "$d" -maxdepth 3 -type f -name "version-*.txt" -printf '%T@ %P\n' | sort -n | awk '{print $2}' | \
    while read -r i; do
      echo "  name: $d/$i"
      cat "$d/$i" | sed "s/^/    /"
    done
  fi
done
