# radiolocalized to-do

## Automated updates

- [ ] Practice run of `scripts/auto-update.sh` locally (`ddev exec scripts/auto-update.sh`)
- [ ] Decide how the server handles its updated `composer.lock` so `git pull` does not conflict
- [ ] Set up the server cron entry (user, schedule, log destination for Quinn)

## Drupal 11

- [ ] Visual review of the site on 11.4.13
- [x] Commit the upgrade (`01c4009`)
- [ ] Confirm production PHP is 8.3 or newer before deploying
- [x] Remove the theme's dead `stylesheets-remove` (`0306e78`)
- [ ] Update the theme `description` ("A custom Drupal 9/10 theme.")
- [x] Restore the Twig debug settings in `web/sites/development.services.yml`, and move `file-mapping` under `extra.drupal-scaffold` (`0306e78`)
- [x] Refresh the `composer.lock` content hash (`0306e78`)
- [ ] Review the 8 advisories Composer reports on 3 packages (`composer audit`)
- [ ] Fix the `views.view.places` schema mismatch (`style.options.data_source`)
- [x] Update `scripts/auto-update.sh` header comment; core stays `^11`; dry-run check added (`0306e78`)

## Mixcloud cleanup

- [ ] Remove or rework `MixcloudPlayerBlock::getSongData()`, which reads the removed `field_song` and always returns an empty list

## Production

- [ ] Confirm production has `private/` with the Google credentials file and the `song_sheets_import` settings, so song import works there

## Security

- [ ] Revoke the old Google Maps API key once its Google account is located (the key is unused; the site uses Leaflet)

## Mixcloud

- [ ] Phase 2: export song timestamps in Mixcloud's cue format from the episode edit page
- [ ] Minor tweaks to the playback sync noted at the end of `2026.02.12b--mixcloud-player`

## Theme

- [ ] Remove `gulpfile.js` from the theme (replaced by the Vite workflow)
- [ ] Optional: replace the manual "resave `styles.scss`" workaround for new SCSS files (options listed in `2026.02.12a--theme-cleanup`)

## Content

- [ ] Publish the About page draft from `2026.02.14--about-page-rewrite` if not already live

## Site instructions

- [ ] Update `AGENTS.md`: it references Drupal 11 (that part is now accurate locally, core 11.4.13; production is still 10.6.3), points to an `INSTRUCTIONS.md` that no longer exists, and contains a pasted chat excerpt plus open questions that now live in these notes files
