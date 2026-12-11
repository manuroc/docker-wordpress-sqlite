#!/usr/bin/env sh
apk --no-cache add curl
for i in $(seq 1 10); do curl -fs wordpress > /dev/null && break || { echo -n '.'; sleep 1; }; done;
curl --silent --fail http://wordpress/wp-admin/install.php | grep 'wp-core-ui'

# Security headers are set by nginx
curl --silent --fail --head http://wordpress/wp-admin/install.php | grep -i '^x-content-type-options: nosniff'

# robots.txt without a physical file is handed to WordPress (a fresh image is not installed yet, so WordPress redirects to the installer; it used to be a plain 404)
code=$(curl --silent --output /dev/null --write-out '%{http_code}' http://wordpress/robots.txt)
[ "$code" != "404" ] || { echo "robots.txt returned 404"; exit 1; }
