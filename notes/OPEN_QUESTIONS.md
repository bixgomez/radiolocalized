# radiolocalized open questions

## Updates and upgrades

- Where should backups be stored off-site before automated updates are relied on? (Richard)
- When, and how, should Drupal core be included in the automated update run? (Richard)
- Are the `rdf` and `color` modules in use? They are the remaining blockers for Drupal 11. (Richard)

## Song import

- Of the two "Length" columns in the sheets (track length and actual play time), which maps to `field_duration`, and should the other be stored? (Richard)
- Should the importer create missing Episode nodes, or only link to episodes that already exist? (Richard)
- When a song match exists (title plus episode number), should the default be update or skip? (Richard)
- Should importer logs stay in watchdog only, or also go to a dedicated import log file? (Richard)
- Are "A Groovy Kind of Love" and "Walk Into the Temple" (Episode 6) needed? They were missing when episode songs were restored. (Richard)
