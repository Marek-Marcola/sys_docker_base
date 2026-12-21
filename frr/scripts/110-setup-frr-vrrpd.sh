#!/bin/bash

[[ -z $FRR_VRRPD ]] && FRR_VRRPD=0

echo "env config:"
echo "    FRR_VRRPD = $FRR_VRRPD"

if [[ "$FRR_VRRPD" == "yes" ]] || [[ "$FRR_VRRPD" == "1" ]]; then
  echo
  set -x
  mv -v /usr/local/etc/supervisord.d/supervisord-frr-vrrpd.conf{.disabled,}
  { set +ex; } 2>/dev/null
fi
