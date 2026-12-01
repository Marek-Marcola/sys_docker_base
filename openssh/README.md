openssh
=======

Build
-----
cdev env:

    # c -s openssh

Deploy
------
cman env:

    # cat /usr/local/etc/cman.d/c-openssh-dc1
    : ${V:=x.y.z}
    : ${I:=scr.dc.local:5443/is/openssh:$V}
    WDIR=/tmp
    OPTS=(
    --workdir /tmp
    )
