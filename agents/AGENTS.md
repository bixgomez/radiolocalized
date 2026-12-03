# Radio Localized Instructions

Project-specific instructions for `radiolocalized`.

## Context Selection (Required First)

Before doing any Radio Localized work, ask Richard which context we are working in and wait for his answer:

- Radio Localized radio show
- Radio Localized web site

### If "Radio Localized radio show" is selected:

- Restrict all project activity (searches, reads, and filesystem changes) to:
  - `/Users/gilbert/Music/Radio Localized/` (and its subfolders)
- This restriction covers creating, editing, deleting, moving, or renaming files and directories, including changes made indirectly by commands or tools.
- Do not operate outside `/Users/gilbert/Music/Radio Localized/` unless Richard explicitly authorizes the additional path and work.
- Immediately acknowledge this filesystem constraint in a user-facing response, stating the exact absolute path `/Users/gilbert/Music/Radio Localized/`, before reading project files, running commands, or doing any other radio show work.
- For artwork, Mixcloud and Spotify covers, Instagram images, and Mixcloud uploads, follow `ARTWORK.md` in this directory.
- Each show folder, including the blank template, contains a `notes.md`. Use it for quick per-track artist info.
  - Keep this purpose heading as the first line: `# Notes — quick track-by-track info on the artists in this episode.`
  - Follow it with an H1 heading for the episode name.
  - Then add one H2 subheading per track, in playlist order, formatted `## N. Artist — Title`. Leave no body text under the subheadings at first.

#### Creating a New Show

When creating a new show:

1. Duplicate the blank template directory:
   - Source: `/Users/gilbert/Music/Radio Localized/Radio Localized 000 - Blank Template`
2. Rename the duplicated directory to:
   - `/Users/gilbert/Music/Radio Localized/Radio Localized [show number] - [Show Name]`
   - Use a three-digit zero-padded show number (for example, Episode 52, "Philadelphia" becomes `Radio Localized 052 - Philadelphia`).
3. Rename the `.RPP` (REAPER project) file inside the new directory to match (`Radio Localized [show number] - [Show Name].RPP`, matching the template's `.RPP` extension casing).
4. Confirm the new directory contains an empty `export` folder, and create it if missing. The template renders into `export/` (an MP3 and a 24-bit AIFF, named after the project), so no render settings need changing.
5. Rename `radio_localized_playlist.csv` to `radio_localized_[show]_playlist.csv`, where `[show]` is a short lowercase name for the show using underscores (for example, `radio_localized_philadelphia_playlist.csv`).

#### Playlist CSV

The playlist CSV format and rules are documented in `README.md` inside the blank template (and in every show folder copied from it). Follow that file when creating or filling in a playlist CSV. In short:

- Columns, in order: Title, Artist, Album, Year, Label, Link, Start Time, End Time, Duration, Notes.
- One row per track, in playlist order.
- Fill in only what the source shows; leave unknown fields blank.
- Duration is `M:SS`; Start Time and End Time are `H:MM:SS` positions in the REAPER project, filled in after layout.
- Plain text only (straight quotes and apostrophes), artist names in normal capitalization, several artists in one quoted field.
- Flag explicit tracks in Notes as `Explicit (per Spotify)`.

#### Show Folder Layout

- `Radio Localized [show number] - [Show Name].RPP`: the REAPER project. RPP files use CRLF line endings; preserve them when editing (sed `$` will not match without handling `\r`).
- `source/`: all media. The project's record path is `source`, so new recordings land here. Media `FILE` paths in the RPP are relative (for example, `source/Lost Highway.aif`).
- `export/`: render output (MP3 plus 24-bit AIFF, named after the project, entire project range).
- `Backups/`: REAPER's automatic backups. Copy the RPP here (timestamped) before any scripted edit.
- Tracks, in order: Voice, Songs A, Songs B, Intro music, Spotify capture.

#### Editing the RPP

- Only edit an RPP while REAPER is closed (check with `pgrep -l REAPER`); otherwise REAPER overwrites the changes on its next save. Ask Richard to save and quit first.
- After editing, verify that every `<` section has a matching `>`, that every line still ends in CRLF, and that the item count is what was intended.

#### Finding Tracks on Bandcamp

- Search each playlist track on Bandcamp and record the track URL in the CSV Link column. Leave Link blank when the track is not sold there.
- Bandcamp blocks automated fetching, so use Claude in Chrome. Search results load best with an in-page `fetch` plus `DOMParser` via the JavaScript tool; navigate to each artist subdomain directly, since cross-subdomain fetches fail.
- When an artist's own page does not sell a track, check the label's Bandcamp page.
- Richard may ask to add tracks to his cart at minimum price. Check each price on the page (some are fixed, some are in GBP), uncheck mailing-list boxes, and never check out; leave payment to Richard.
- Tracks that are not on Bandcamp, or that are sold only as part of an album Richard does not want to buy, get captured from Spotify instead.

#### Spotify Capture

Spotify audio is recorded into the show's "Spotify capture" track through BlackHole.

One-time macOS setup (already done on Richard's machine):

- BlackHole 2ch is installed.
- Audio MIDI Setup has a Multi-Output Device named "Spotify Capture": External Headphones (primary) plus BlackHole 2ch, with drift correction on BlackHole. Everything runs at 48 kHz.
- The menu-bar volume slider does not work on a multi-output device. Keep the BlackHole slider at maximum in Audio MIDI Setup and set listening level with the External Headphones slider.

Before each capture:

- System output: "Spotify Capture".
- Spotify: streaming quality Very high or Lossless, Normalize volume on (Normal level), Crossfade off, app volume 100%.
- REAPER: input device BlackHole 2ch, output External Headphones. Arm the "Spotify capture" track (stereo input 1/2).
- Keep system sounds out of the recording: set Sound Effects to play through External Headphones or the built-in speakers (not the selected output device), turn off interface sound effects and volume-change feedback, turn on Do Not Disturb, and close apps that make noise (browsers, Teams, Zoom, Slack).
- Turn off Autoplay in Spotify's settings (under Playback), so nothing plays after the playlist ends.
- REAPER keeps recording until it is stopped by hand; time selection auto punch does not stop the transport. Any overshoot past the playlist is silence (or autoplay, if it was left on) and gets cut off when the capture is split.

After the capture:

- Switch REAPER's input device back to the USB Audio CODEC before recording voice. While BlackHole is the input, the Voice track's input 1 is BlackHole too.
- Check the waveform for stray spikes in quiet gaps.

#### Splitting a Capture Into Songs

- Find the song boundaries with ffmpeg silence detection on the capture WAV in `source/`:
  `ffmpeg -hide_banner -nostats -i "<capture>.wav" -af silencedetect=noise=-60dB:d=0.5 -f null - 2>&1 | grep silence_`
- Pair each `silence_end` with the next `silence_start` to get one segment per song. Check the segment lengths against the CSV Duration column (they run a few seconds short, since the quiet heads and tails fall inside the gaps) and drop the autoplay segments after the last playlist track. The number of segments must match the number of playlist tracks; songs that play gaplessly into each other leave no silence and merge into one segment, so find those boundaries by duration and confirm them with Richard.
- With REAPER closed and the RPP backed up, replace the long capture item with one item per song:
  - Each item stays at its original timeline position: `SOFFS` is the segment start within the WAV, and `POSITION` is the capture item's `POSITION` plus the segment start minus the capture item's own `SOFFS`. Pad about 0.25 seconds into the gaps on each side, with 10 ms fades.
  - Name each item `NN Artist - Title` (for example, `01 Kurt Vile - Philly's been good to me`); in REAPER this shows as the take name.
  - Checkerboard the items: odd-numbered songs on Songs A, even-numbered on Songs B, keeping the running order.
  - Give each new item fresh `IGUID` and `GUID` values and a unique `IID`.
- Remove the original long item from the Spotify capture track, but leave the WAV in `source/`.

#### Checking Levels

- Measure each song's integrated loudness with ffmpeg's `ebur128=peak=true` filter, using each item's `SOFFS` and `LENGTH` (as `-ss` and `-t`) on the source WAV.
- With Spotify's Normalize volume on, captures arrive at about -14 LUFS, within about 1 dB of each other. When that is the case, leave the item gains alone; Songs A and B already have compression and limiting.
- If a song is clearly out of line, adjust that item's gain (item `VOLPAN`) rather than the track, so the track FX see a consistent input.
- A song with a high loudness range (LRA) can measure quiet without sounding quiet; listen before changing it.

### If "Radio Localized web site" is selected:

- Follow all "Specific Site Work" rules in `/Users/gilbert/AGENTS/AGENTS.md` for `radiolocalized`:
  - Restrict all filesystem changes to:
    - `/Users/gilbert/Sites/ RADIO LOCALIZED/`
    - `/Users/gilbert/Sites/ RADIO LOCALIZED/notes/`
  - Immediately acknowledge both exact absolute paths in a user-facing response before reading project files, running commands, starting logging, or doing any other project work.
  - Follow the platform check and coding guidelines requirements in `/Users/gilbert/AGENTS/AGENTS.md` (including reading `/Users/gilbert/AGENTS/CODING_GUIDELINES.md` and any applicable language or SCSS guidelines).
