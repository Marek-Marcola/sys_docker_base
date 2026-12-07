lua
===

Build
-----
cdev env:

    # c -s lua

Deploy
------
cman env:

    # cat /usr/local/etc/cman.d/c-lua
    : ${V:=x.y.z}
    : ${I:=scr.dc.local:5443/is/lua:$V}
    WDIR=/tmp
    OPTS=(
    --workdir /tmp
    )
