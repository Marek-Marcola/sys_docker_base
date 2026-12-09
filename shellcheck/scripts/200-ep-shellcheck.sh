#!/bin/bash

[[ -z $SHELLCHECK_OPTS ]] && SHELLCHECK_OPTS=""

echo "env config:"
echo "    SHELLCHECK_OPTS = $SHELLCHECK_OPTS"
echo "    CONTAINER_ARGS  = ${CONTAINER_ARGS[*]}"
echo

set -x
shellcheck --version
{ set +x; } 2>/dev/null

if [[ -n "$CONTAINER_ARGS" ]]; then
  if [[ -d "${CONTAINER_ARGS[0]}" ]]; then
    SF=$(ls -- "${CONTAINER_ARGS[0]}"/*.sh 2>/dev/null)
    if [[ -n $SF ]]; then
      for f in $SF; do
        echo
        set -x
        shellcheck $SHELLCHECK_OPTS "$f"
        { set +x; } 2>/dev/null
      done
    else
      echo
      echo "I: no shell script(s) found in: " "${CONTAINER_ARGS[0]}"
    fi
  else
    set -x
    shellcheck $SHELLCHECK_OPTS "${CONTAINER_ARGS[@]}"
    { set +x; } 2>/dev/null
  fi
else
  SF=$(ls -- *.sh 2>/dev/null)
  if [[ -n $SF ]]; then
    for f in $SF; do
      echo
      set -x
      shellcheck $SHELLCHECK_OPTS "$f"
      { set +x; } 2>/dev/null
    done
  else
    echo
    echo "I: no shell script(s) found in: $(pwd)"
  fi
fi
