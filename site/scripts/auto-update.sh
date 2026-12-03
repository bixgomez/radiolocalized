#!/usr/bin/env bash
#
# Applies available Composer updates and any resulting database updates.
#
# composer.json requires Drupal core ^11, so `composer update` takes core
# minor and patch releases along with contrib modules and other libraries.
# Major core upgrades stay manual.
#
# Usage, from an environment that has composer and PHP:
#   Local (DDEV): ddev exec scripts/auto-update.sh
#   Server:       /var/www/html/radiolocalized/scripts/auto-update.sh
#
# A `composer update --dry-run` runs first. If it fails, or reports nothing to
# change, the script exits without enabling maintenance mode.
#
# If composer.lock is unchanged after the update, the script stops without
# touching the database. Otherwise it writes a gzipped database dump to
# backups/, keeps the newest BACKUPS_TO_KEEP of those dumps, then runs
# database updates and a cache rebuild.
#
# Any failure after maintenance mode is enabled exits non-zero and leaves the
# site in maintenance mode.

set -euo pipefail

PROJECT_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DRUSH="${PROJECT_ROOT}/vendor/bin/drush"
BACKUP_DIR="${PROJECT_ROOT}/backups"
BACKUP_PREFIX="auto-update-"
BACKUPS_TO_KEEP=7

log() {
  printf '[%s] %s\n' "$(date '+%Y-%m-%d %H:%M:%S')" "$*"
}

# Restores the maintenance mode state the site had before this run.
finish() {
  if [[ "$was_in_maintenance" == "1" ]]; then
    log "Site was already in maintenance mode before this run; leaving it on"
  else
    log "Disabling maintenance mode"
    "$DRUSH" maint:set 0
  fi
  log "Done"
}

cd "$PROJECT_ROOT"
log "Starting update run in ${PROJECT_ROOT}"

log "Checking for updates (composer update --dry-run)"
if ! dry_run_output="$(composer update --dry-run --no-interaction --no-progress 2>&1)"; then
  printf '%s\n' "$dry_run_output"
  log "FAILED: composer update --dry-run; maintenance mode not changed"
  exit 1
fi
printf '%s\n' "$dry_run_output"

if grep -q 'Nothing to modify in lock file' <<<"$dry_run_output"; then
  log "No updates available; maintenance mode not changed"
  log "Done"
  exit 0
fi

was_in_maintenance="$("$DRUSH" maint:get)"

lock_before="$(mktemp)"
trap 'rm -f "$lock_before"' EXIT
cp composer.lock "$lock_before"

log "Enabling maintenance mode"
"$DRUSH" maint:set 1
trap 'log "FAILED at line ${LINENO}; site left in maintenance mode"' ERR

log "Running composer update"
composer update --no-interaction --no-progress

if cmp -s "$lock_before" composer.lock; then
  log "composer.lock unchanged; skipping database updates"
  finish
  exit 0
fi

mkdir -p "$BACKUP_DIR"
backup_file="${BACKUP_DIR}/${BACKUP_PREFIX}$(date '+%Y%m%d-%H%M%S').sql"
log "Dumping database to ${backup_file}.gz"
"$DRUSH" sql:dump --gzip --result-file="$backup_file"

log "Keeping the newest ${BACKUPS_TO_KEEP} dumps"
find "$BACKUP_DIR" -maxdepth 1 -name "${BACKUP_PREFIX}*.sql.gz" \
  | sort -r \
  | tail -n +"$((BACKUPS_TO_KEEP + 1))" \
  | while read -r old_dump; do
      log "Removing ${old_dump}"
      rm -f -- "$old_dump"
    done

log "Running database updates"
"$DRUSH" updatedb --yes

log "Rebuilding caches"
"$DRUSH" cache:rebuild

finish
