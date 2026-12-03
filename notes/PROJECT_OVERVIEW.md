# radiolocalized project overview

## Files here

- `PROJECT_OVERVIEW.md`: this file
- `PROJECT_HISTORY.md`: dated milestones and decisions, linking to branch logs
- `OPEN_QUESTIONS.md`: items waiting on an answer or decision
- `TO_DO.md`: actions that are ours to take
- `<branchname>/`: per-branch logs and supporting files
- `CREDENTIALS.txt`: credential reference (never copy its contents into other notes)

## What the project is

Companion site for Radio Localized, a fortnightly radio show produced for KBFG-FM 107.3 in Seattle. Each episode features music tied to a single place. The site lists each episode's songs, maps each song to its place of origin, and syncs the song list and map with the embedded Mixcloud player during playback.

## Stack

- Drupal 10 (composer-based), PHP, Drush via `vendor/bin/drush`
- Custom theme `radiolocalized`, built with Vite and BrowserSync, Sass with glob imports
- Leaflet maps with OpenStreetMap tiles
- Mixcloud Widget API for public playback
- WaveSurfer.js for timestamping on the episode edit form
- Google Sheets API (`google/apiclient`) for importing song data
- Notable contrib: EVA, Geofield, Geofield Map, Address, Pathauto, Token, Admin Toolbar, Media Bulk Upload, Twig Suggest, Quick Edit

## Environments

- Local: DDEV, project root `/Users/gilbert/Sites/LINODE/var/www/html/radiolocalized/`
- Production: Linode VPS (Ubuntu), `/var/www/html/radiolocalized`, https://radiolocalized.com
- Repository: https://github.com/bixgomez/radiolocalized (prod tracks `origin/main`)

## Where things live

- Config: `config/sync/`
- Custom modules: `web/modules/custom/`
  - `song_sheets_import`: Google Sheets import form at `/admin/config/content/song-sheets-import`, WaveSurfer player and Set/GoTo timestamp controls on the episode edit form
  - `radiolocalized_mixcloud`: Mixcloud player block for the `player` region, highlights the active song from playback progress events
  - `episode_audio_linker`: links audio media to episodes by episode number in the media title
- Custom theme: `web/themes/custom/radiolocalized/` (source JS in `js/`, Sass in `sass/`, compiled output in `dist/`)
- One-off data scripts: `scripts/` (run with `drush php:script`, dry run by default, `--execute` to apply)
- Google credentials: `private/` at the project root (gitignored), paths set in `settings.local.php`

## Content model

- `episode`: episode node; songs are shown via the EVA display `eva_episode_songs`
- `song`: references its episode via `field_episode` (entity reference) and `field_episode_number` (integer, used for duplicate detection on import); references a `place` via `field_place`
- `place`: geolocated node used for map points
- `artist`: created on the fly by the importer

## Key systems

- Studio and broadcast split: editing uses local MP3 files with WaveSurfer for full seek control; public playback uses the Mixcloud embed as the master clock, and the UI reflects playback without seeking. See `2026.02.12b--mixcloud-player/radiolocalized-mixcloud-architecture-notes.md`.
- Song teasers carry `data-start` and `data-end` attributes; the Mixcloud JS reads timestamps from the DOM and triggers the existing accordion and map behavior.
- `region.html.twig` adds an `empty-region` class when a region has no text content; regions holding iframes or maps (`player`, `map`) use their own templates to skip that check.

## People

- Richard Gilbert: developer, and producer of the radio show
