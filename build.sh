#!/bin/sh
# Builds the static site into ./site
set -e
node --test
mkdir -p site/data
cp index.html style.css i18n.js finance.js project.js app.js map.js india.js nav.js motion.js og-image.png site/
cp data/*.js site/data/
sed -i "s#__SITE_URL__#https://$VERCEL_PROJECT_PRODUCTION_URL/#g; s#<html lang=\"en\">#<html lang=\"en\" data-host=\"web\">#" site/index.html
