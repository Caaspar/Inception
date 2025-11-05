#!/bin/bash
set -e

if [ ! -f /var/www/html/wp-config.php ]; then
	curl -O https://wordpress.org/latest.tar.gz
	tar -xzf latest.tar.gz --strip-components=1
	rm latest.tar.gz

	wp config create \
		--dbname="$MYSQL_DATABASE" \
		--dbuser="$MYSQL_USER" \
		--dbpass="$MYSQL_PASSWORD" \
		--dbhost="mariadb:3306" \
		--allow-root

	wp core install \
		--url="http://${DOMAIN_NAME}" \
		--title="$WP_TITLE" \
		--admin_user="$WP_ADMIN_USER" \
		--admin_password="$WP_ADMIN_PASSWORD" \
		--admin_email="$WP_ADMIN_EMAIL" \
		--skip-email \
		--allow-root
	
	wp user create "$WP_USER" "$WP_USER_EMAIL" --user_pass="$WP_USER_PASSWORD" --allow-root || true
fi

php-fpm8.2 -F
