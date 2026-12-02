#!/bin/bash

shopt -s nullglob

[[ -z $OPENSSH_ID   ]] && OPENSSH_ID=""
[[ -z $OPENSSH_CONF ]] && OPENSSH_CONF=/usr/local/etc/ssh/sshd_config${OPENSSH_ID:+_}${OPENSSH_ID}
[[ -z $OPENSSH_OPTS ]] && OPENSSH_OPTS=""

echo "env config:"
echo "    OPENSSH_ID   = $OPENSSH_ID"
echo "    OPENSSH_CONF = $OPENSSH_CONF"
echo "    OPENSSH_OPTS = $OPENSSH_OPTS"
echo

if [[ ! -f $OPENSSH_CONF ]]; then
  echo "E: no config file: $OPENSSH_CONF"
  exit 1
fi

B=/usr/local/etc/ssh

set -x
if [ ! -f $B/ssh_host_ed25519_key ]; then
  ssh-keygen -t ed25519 -f $B/ssh_host_ed25519_key -N ''
  chmod 600 $B/ssh_host_ed25519_key || true
fi
if [ ! -f $B/ssh_host_rsa_key ]; then
  ssh-keygen -t rsa -b 4096 -f $B/ssh_host_rsa_key -N ''
  chmod 600 $B/ssh_host_rsa_key || true
fi

mkdir -p /run/sshd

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
sshd -V
exec /usr/local/openssh/sbin/sshd -D -e -f "$OPENSSH_CONF" $OPENSSH_OPTS
