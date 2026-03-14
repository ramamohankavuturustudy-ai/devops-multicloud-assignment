#!/bin/bash

DATE=$(date +%F)

tar -czf /backups/apache_backup_$DATE.tar.gz /etc/apache2 /var/www/html

tar -tzf /backups/apache_backup_$DATE.tar.gz > /backups/apache_verify_$DATE.log
