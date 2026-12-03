# radiolocalized project history

## 2025-09-09

- Google Sheets song import module `song_sheets_import` built. See [2025.09.09--songs-manager](2025.09.09--songs-manager/2025.09.09--songs-manager.md).

## 2026-01-31

- Site restored to the rebuilt Linode server from the git repo; DB dump scanned and judged safe. See [2026.01.31--rebuilding-radiolocalized](2026.01.31--rebuilding-radiolocalized/2026.01.31--rebuilding-radiolocalized.md).

## 2026-02-06

- Duplicate songs removed; song to place and episode to song relationships restored from the old database using scripts in `scripts/`. See [2025.09.09--songs-manager](2025.09.09--songs-manager/2025.09.09--songs-manager.md).

## 2026-02-07

- Leaflet map initialization wrapped in `once()`; `core/jquery.once` replaced with `core/once`. See [2026.02.07--js-errors-on-episode-page](2026.02.07--js-errors-on-episode-page/2026.02.07--js-errors-on-episode-page.md).
- Edit page template suggestion and body classes added for node edit pages. See [2026.02.07--episode-edit-workflow](2026.02.07--episode-edit-workflow/2026.02.07--episode-edit-workflow.md).

## 2026-02-08

- WaveSurfer player and songs table added to the episode edit form as extra fields. See [2026.02.08--radiolocalized-session](2026.02.08--radiolocalized-session/2026.02.08--radiolocalized-session.md).

## 2026-02-09

- Decision: the song to episode relationship is song-first, via `field_episode` on songs. EVA installed to show songs on episode pages. See [2026.02.07--episode-edit-workflow](2026.02.07--episode-edit-workflow/2026.02.07--episode-edit-workflow.md).
- Song info switched from hover to click; map centering fixed for songs without coordinates. See [2026.02.09--episode-fe-behavior](2026.02.09--episode-fe-behavior/2026.02.09--episode-fe-behavior.md).
- Theme build moved from gulp to Vite and BrowserSync; Font Awesome replaced with Iconify. See [2026.02.09b--vite-based-theme](2026.02.09b--vite-based-theme/2026.02.09b--vite-based-theme.md).
- Song accordion reviewed and hardened (escaped output, `type="button"`, ARIA state, coordinate validation, reveal animation, auto-scroll). See [2026.02.09c--episode-fe-behavior](2026.02.09c--episode-fe-behavior/2026.02.09c--episode-fe-behavior.md).

## 2026-02-10

- Google service account key moved to `private/` and scrubbed from git history; Google Maps API key moved to a `settings.local.php` override and scrubbed. Deployed to production. See [2026.02.10a--secure-sensitive-info](2026.02.10a--secure-sensitive-info/2026.02.10a--secure-sensitive-info.md).
- Map bounds padding added; `empty-region` class added to region preprocessing. See [2026.02.10b--map-improvements](2026.02.10b--map-improvements/2026.02.10b--map-improvements.md).

## 2026-02-11

- Drupal core updated 10.5.3 to 10.6.3, contrib updated to D11-compatible versions, `psy/psysh` advisory resolved. Decision: Drupal 11 upgrade deferred, blocked by `drupal/rdf` and `drupal/color`. See [2026.02.11a--security-updates](2026.02.11a--security-updates/2026.02.11a--security-updates.md).

## 2026-02-12

- Automatic pickup of new SCSS files abandoned; workaround is to resave `sass/styles.scss`. Song accordion content reworked to album, year, and place. See [2026.02.12a--theme-cleanup](2026.02.12a--theme-cleanup/2026.02.12a--theme-cleanup.md).
- Decision: separate studio (local MP3 and WaveSurfer) from broadcast (Mixcloud embed as master clock). `radiolocalized_mixcloud` module and `field_mixcloud_url` added. See [2026.02.12b--mixcloud-player](2026.02.12b--mixcloud-player/2026.02.12b--mixcloud-player.md).

## 2026-02-13

- `field_song` removed from Episode; songs table on the edit form moved to view block display `block_episode_songs`. See [2026.02.12b--mixcloud-player](2026.02.12b--mixcloud-player/2026.02.12b--mixcloud-player.md).

## 2026-02-14

- About page content redrafted. See [2026.02.14--about-page-rewrite](2026.02.14--about-page-rewrite/2026.02.14--about-page-rewrite.md).

## 2026-02-15

- Unused Mapbox token removed from theme JS and git history, token rotated; esbuild override added for a dev-server advisory; production reset to the rewritten `origin/main`. See [2026.02.15a--remove-mapbox-paarticulars](2026.02.15a--remove-mapbox-paarticulars/2026.02.15a--remove-mapbox-paarticulars.md).

## 2026-11-18

- Project notes files created, seeded from the branch logs above.
- Upgraded locally from Drupal 10.6.3 to 11.4.13 (Drush 13.8.1). Uninstalled `color`, `rdf` and `tour`; allowed the `symfony/runtime` Composer plugin. See [2026.11.18a--drupal-updates](2026.11.18a--drupal-updates/2026.11.18a--drupal-updates.md).
- Nightly automated update plan drafted (maintenance mode, contrib-first `composer update`, `updb`, `cr`). See [2026.11.18a--drupal-updates](2026.11.18a--drupal-updates/2026.11.18a--drupal-updates.md).

## 2026-11-19

- Drupal 11 upgrade committed (`01c4009`). Decision: core stays at `^11`, so nightly runs take core minor and patch releases. Update script gains a `composer update --dry-run` gate so maintenance mode is only enabled when there is work. See [2026.11.18a--drupal-updates](2026.11.18a--drupal-updates/2026.11.18a--drupal-updates.md).
