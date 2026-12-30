#!/bin/sh
# Reports whether Happ's TUN interface exists. That means the tunnel is up,
# not that the remote server is answering.
if [ -e /sys/class/net/happ-xray ]; then
    echo '{"text":"VPN ON","class":"on","tooltip":"Happ tunnel is up"}'
else
    echo '{"text":"VPN OFF","class":"off","tooltip":"No Happ tunnel: traffic is direct"}'
fi
