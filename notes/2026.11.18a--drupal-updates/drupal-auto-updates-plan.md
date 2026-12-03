# Drupal auto-updates plan (Linode server)

Logged 2026-11-18 from a voice discussion. Planning only: nothing has been run on the server yet.

## Current setup

- Drush is available on the server.
- WordPress sites auto-update nightly, with database backups.
- Backups are not yet saved off-site.
- This Drupal site is the first Drupal site on the rebuilt server.
- The server has been hacked twice before and was rebuilt from scratch each time.
- Quinn is installed on the server and summarizes changes made by cron jobs.

## Plan: nightly cron job

1. Turn maintenance mode on.
2. Run composer update, scoped to contrib packages first (not core).
3. Guard: check whether Composer actually changed anything (for example, compare composer.lock before and after). If nothing changed, turn maintenance mode off and stop.
4. If something changed, run drush updb (database updates).
5. Run drush cr (cache rebuild).
6. Turn maintenance mode off.

## Why update often

Frequent small minor and patch updates are easier and safer than letting them pile up into stacked major version jumps.

## Open items

- Save backups off-site before relying on automated updates.
- Decide when and how to include Drupal core in the automated run.
