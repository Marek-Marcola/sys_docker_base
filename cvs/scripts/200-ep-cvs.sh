#!/bin/bash

[[ -z $CVS_PORT ]] && CVS_PORT=2401
[[ -z $CVS_OPTS ]] && CVS_OPTS=""

CVS_OPTS=${CVS_OPTS//__/ }

echo "env config:"
echo "    CVS_PORT = $CVS_PORT"
echo "    CVS_OPTS = $CVS_OPTS"
echo

B=/usr/local/etc/cvs

if [[ -d $B/group ]]; then
  cd $B/group
  for g in *; do
    if ! getent group $g > /dev/null 2>&1; then
      echo | xargs -L1 -t ./$g
    fi
  done
  cd /
fi

if [[ -d $B/passwd ]]; then
  cd $B/passwd
  for u in *; do
    if ! getent passwd $u > /dev/null 2>&1; then
      echo | xargs -L1 -t ./$u
    fi
  done
  cd /
fi

set -x
cvs --version
exec socat TCP4-LISTEN:$CVS_PORT,fork EXEC:"/usr/local/cvs/bin/cvs -f $CVS_OPTS pserver"
