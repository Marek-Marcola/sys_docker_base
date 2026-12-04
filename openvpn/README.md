openvpn
=======

Build
-----
cdev env:

    # c -s openvpn

Deploy
------
cman env:

    # cat /usr/local/etc/cman.d/c-openvpn-dc1
    : ${V:=x.y.z}
    : ${I:=scr.dc.local:5443/is/openvpn:$V}
    OPTS=(
    --network host
    --volume /usr/local/etc/pki:/usr/local/etc/pki:ro
    --volume /usr/local/etc/$A:/usr/local/etc/$APN:ro
    --volume /var/opt/$APN/$A:/var/opt/$APN:rw
    --privileged
    --tty
    --env OPENVPN_ID=$API
    )
    INIT=(
     "install -m 755 -o root -g root -v -d /usr/local/etc/$A"
     "install -m 755 -o none -g none -v -d /var/opt/$APN/$A"
     "install -m 755 -o none -g none -v -d /var/opt/$APN/$A/log"
     "install -m 755 -o none -g none -v -d /var/opt/$APN/$A/run"
    )
