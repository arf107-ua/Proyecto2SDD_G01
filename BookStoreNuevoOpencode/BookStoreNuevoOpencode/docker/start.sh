#!/bin/sh
set -eu
APP=/usr/local/tomcat/webapps/ROOT
mkdir -p /data
java -Dderby.system.home=/data -cp "$APP/WEB-INF/lib/derby.jar:$APP/WEB-INF/lib/derbynet.jar" org.apache.derby.drda.NetworkServerControl start -h 127.0.0.1 -p 50124 &
java -cp "/opt/bookstore:$APP/WEB-INF/lib/derbyclient.jar" InitDatabase "$APP/WEB-INF/descr/sql"
exec catalina.sh run
