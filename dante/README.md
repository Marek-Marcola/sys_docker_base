dante
=====

Build
-----
cdev env:

    # c -s dante

Deploy
------
cman env:

    # cat /usr/local/etc/cman.d/c-dante-dc1
    : ${V:=x.y.z}
    : ${I:=scr.dc.local/is/dante:$V}
    OPTS=(
    --publish $(ipa brint1):1080:1080/tcp
    --volume /usr/local/etc/$A:/usr/local/etc/dante
    --env DANTE_ID=fw1
    )
