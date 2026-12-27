#!/usr/bin/env bash
# Creates the MySQL database of User Management when the image is built (see /infrastructure/api/restgym-mysql.sh)

source /infrastructure/api/restgym-mysql.sh

restgym_mysql_init <<SQL
CREATE DATABASE users;
CREATE USER usermanagement@localhost IDENTIFIED BY 'pass';
GRANT ALL PRIVILEGES ON *.* TO usermanagement@localhost;
USE users;
SOURCE /api/database/schema.sql;
SOURCE /api/database/data.sql;
SQL
