#!/bin/bash

[[ -z $BACNET_STACK_CMD ]] && BACNET_STACK_CMD=bacserv
[[ -z $BACNET_STACK_OPT ]] && BACNET_STACK_OPT=""

BACNET_STACK_OPT=${BACNET_STACK_OPT//__/ }

echo "env config:"
echo "    BACNET_STACK_CMD = $BACNET_STACK_CMD"
echo "    BACNET_STACK_OPT = $BACNET_STACK_OPT"
echo

set -x
cd /var/opt/bacnet
exec setpriv --reuid=666 --regid=666 --clear-groups --no-new-privs \
  "$BACNET_STACK_CMD" --version
exec setpriv --reuid=666 --regid=666 --clear-groups --no-new-privs \
  "$BACNET_STACK_CMD" $BACNET_STACK_OPT
