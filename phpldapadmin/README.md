phpldapadmin
============

Build
-----
cdev env:

    # c -s phpldapadmin

Deploy
------
cman env:

    # cat /usr/local/etc/cman.d/c-phpldapadmin-dc1
    : ${V:=x.y.z}
    : ${I:=scr.dc.local:5443/is/phpldapadmin:$V}
    OPTS=(
    --publish $(ipa brsvc1):8082:8080
    --volume /usr/local/etc/$A:/usr/local/etc/phpldapadmin
    --volume /var/opt/nginx/c-nginx-$APN-$API:/var/opt/nginx/c-nginx-$APN-$API
    --env NGINX_INIT=0
    --env NGINX_PHP=1
    --env NGINX_ID=c-nginx-$APN-$API
    )
    INIT=(
     "install -m 755 -o root -g root -v -d /usr/local/etc/$A"
     "install -m 755 -o root -g root -v -d /var/opt/nginx/c-nginx-$APN-$API"
    )
