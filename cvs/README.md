cvs
===

Build
-----
cdev env:

    # c -s cvs

Deploy
------
cman env:

    # cat /usr/local/etc/cman.d/c-cvs-dc5
    : ${V:=x.y.z}
    : ${I:=scr.dc.local:5443/is/cvs:$V}
    OPTS=(
    --publish 2401:2401
    --volume /usr/local/etc/c-cvs-dc5:/usr/local/etc/cvs:ro
    --volume /var/opt/cvs/c-cvs-dc5:/cvs:rw
    --env CVS_OPTS=--allow-root=/cvs/cvsroot_sys
    )
