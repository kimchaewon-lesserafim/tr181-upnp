#!/bin/sh
ulimit -c unlimited
name="tr181-upnp"

case $1 in
    start|boot)
	${name} -D
        ;;
    stop|shutdown)
        if [ -f /var/run/${name}.pid ]; then
            kill `cat /var/run/${name}.pid`
        else
            killall ${name}
	fi
        ;;
    debuginfo)
        ubus-cli "UPnP.?"
        ;;
    restart)
        $0 stop
        $0 start
        ;;
    *)
        echo "Usage : $0 [start|boot|stop|shutdown|debuginfo|restart]"
        ;;
esac
