#!/bin/bash
set -e

# Run the initialization SQL file
mysql -uroot -p"$MYSQL_ROOT_PASSWORD" < /docker-entrypoint-initdb.d/init.sql

# Continue with the original entry point script
exec "$@"
