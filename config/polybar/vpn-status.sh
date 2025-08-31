# !/bin/bash

IFACE="usa1"

if systemctl is-active --quiet wg-quick@$IFACE; then
    echo "%{F#00FF00} VPN ON%{F-}"
else
    echo "%{F#FF5555} VPN OFF%{F-}"
fi
