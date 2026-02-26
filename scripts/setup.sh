#!/usr/bin/env bash
set -e

echo "Downloading WordPress core..."
lando wp core download --path=wordpress

echo "Creating wp-config.php..."
lando wp config create \
  --dbname=wordpress \
  --dbuser=wordpress \
  --dbpass=wordpress \
  --dbhost=database \
  --path=wordpress

echo "Installing WordPress..."
lando wp core install \
  --url=http://blocks-template.lndo.site \
  --title="Blocks Template" \
  --admin_user=admin \
  --admin_password=admin \
  --admin_email=admin@example.com \
  --path=wordpress

echo "Copying theme and plugin..."
cp -r src/themes/blocks-theme wordpress/wp-content/themes/
cp -r src/plugins/hello-blocks wordpress/wp-content/plugins/

echo "Activating theme and plugin..."
lando wp theme activate blocks-theme --path=wordpress
lando wp plugin activate hello-blocks --path=wordpress

echo "Adding demo content..."
lando wp post create \
  --post_title="Hello World" \
  --post_content="Welcome to Blocks Template. Try inserting the 'Hello Blocks' custom block from the block inserter." \
  --post_status=publish \
  --path=wordpress

lando wp post create \
  --post_type=page \
  --post_title="About" \
  --post_content="This is the about page. Edit it in the block editor." \
  --post_status=publish \
  --path=wordpress

echo "Done. Visit http://blocks-template.lndo.site"
