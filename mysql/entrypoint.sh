#!/bin/bash 

if [  -f /tmp/mysql_secret_password.txt ]; then 
    PASSWORD=$(cat /tmp/mysql_secret_password.txt)
    echo "Accessed root password" 
else 
    echo "Password file not found"
    exit 1 
fi    

# making it avaibale as env
export MYSQL_ROOT_PASSWORD=$PASSWORD 
rm -rf /tmp/mysql_secret_password.txt
exec /entypoint.sh mysqld