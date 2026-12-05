# EmberReel: movie streaming starter (Laravel, MySQL, Video.js, HLS)

**Status:** PHP files pass a syntax check. The app has not been installed or run, so expect to fix some issues on first launch.

## Install
Needs PHP 8.2+, Composer, and FFmpeg (for uploads). On Windows, run in Git Bash or WSL.

    bash setup.sh
    cd ../emberreel-site
    php artisan serve                      # http://127.0.0.1:8000
    php artisan queue:work --timeout=14400 # second terminal, converts uploads

Register on the site, then: `php artisan user:admin you@example.com`

It starts on SQLite. For MySQL, create a database, set `DB_CONNECTION=mysql`, `DB_HOST`, `DB_PORT`, `DB_DATABASE`, `DB_USERNAME`, `DB_PASSWORD` in `.env`, then run `php artisan migrate --seed`.

## Movie data
Put your TMDB "API Read Access Token" in `TMDB_TOKEN`, then:

    php artisan tmdb:import movie --pages=3
    php artisan tmdb:import series --pages=2

TMDB gives information and artwork, not the right to stream. Scores are TMDB scores, not IMDb. Check TMDB's terms before commercial use; it requires attribution and a separate commercial agreement.

## Demo videos
Three Blender open movies are seeded using public test streams, which may stop working. Replace them with your own.

## Large uploads
Raise `upload_max_filesize` and `post_max_size` in php.ini (and `client_max_body_size` in Nginx).

## Not included yet
- **Payments.** "Demo premium" only works when `APP_ENV=local`. Add M-Pesa (Daraja), Stripe or similar and set `premium_until` only after a verified payment.
- Email verification and password reset.
- Email or push notifications (in-site only). With many users, queue them.
- Cloud storage and CDN. Files are served through PHP, fine for testing, not for heavy traffic.
- DRM. Logged-in users can still download streams. External stream URLs are not protected.
- Machine-learning recommendations. These are rule-based, from genres you watch, save and rate.
- Automated tests.

## Before going live
Set `APP_ENV=production`, `APP_DEBUG=false`, use HTTPS, publish terms and a privacy policy, and keep proof of your streaming licences.

## Rename the brand
Change `APP_NAME` in `.env`; colours are at the top of `public/css/app.css`.
