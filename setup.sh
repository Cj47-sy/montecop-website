#!/usr/bin/env bash
# Usage: bash setup.sh [target-folder]
set -euo pipefail
SRC="$(cd "$(dirname "$0")" && pwd)"
TARGET="${1:-../emberreel-site}"
[ -e "$TARGET" ] && { echo "$TARGET already exists; choose another folder."; exit 1; }

composer create-project laravel/laravel "$TARGET" "^12.0"
cp -R "$SRC"/{app,bootstrap,database,routes,resources,public} "$TARGET"/
cd "$TARGET"

sed -i.bak 's/^APP_NAME=.*/APP_NAME=EmberReel/' .env && rm .env.bak
cat >> .env <<'ENV'

TMDB_TOKEN=
DB_QUEUE_RETRY_AFTER=15000
ENV
php -r '$f="config/services.php"; $s=file_get_contents($f); $s=preg_replace("/return \[/", "return [\n    \x27tmdb\x27 => [\x27token\x27 => env(\x27TMDB_TOKEN\x27)],", $s, 1); file_put_contents($f,$s);'
php artisan migrate --seed
php artisan storage:link
echo "Done. Next: cd $TARGET && php artisan serve"
