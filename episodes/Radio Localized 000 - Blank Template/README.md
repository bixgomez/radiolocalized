# Radio Localized show folder

Notes for a show folder copied from `Radio Localized 000 - Blank Template`.

## Rendering

- The project renders into the `export/` folder inside this show folder.
- Each render writes two files named after the project: an MP3 and a 24-bit AIFF.
- The render range is the entire project.
- No render settings need changing for a new show. Keep the `export/` folder, even when empty.

## Playlist CSV

Rename `radio_localized_playlist.csv` to `radio_localized_[show]_playlist.csv`, where `[show]` is a short lowercase name for the show using underscores (for example, `radio_localized_philadelphia_playlist.csv`).

Columns, in this order:

| Column     | Contents                                                                   |
| ---------- | -------------------------------------------------------------------------- |
| Title      | Track title                                                                |
| Artist     | Artist name, in normal capitalization                                      |
| Album      | Album or release the track comes from                                      |
| Year       | Release year                                                               |
| Label      | Record label                                                               |
| Link       | Purchase or listening link for the track                                   |
| Start Time | Where the track starts in the REAPER project, as `H:MM:SS`                 |
| End Time   | Where the track ends in the REAPER project, as `H:MM:SS`                   |
| Duration   | Track length, as `M:SS`                                                    |
| Notes      | Anything worth flagging, such as explicit content (`Explicit (per Spotify)`) |

Rules:

- One row per track, in playlist order.
- Fill in only what the source actually shows. Leave a field blank when it is unknown.
- Fill in Start Time and End Time after the tracks are laid out in REAPER.
- Use plain text: straight quotes and apostrophes, no curly ones.
- Put several artists in one quoted field, separated by commas (for example, `"Mary Lattimore, Jeff Zeigler"`).
