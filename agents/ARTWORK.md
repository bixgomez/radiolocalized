# Radio Localized Artwork Instructions

How episode artwork is found, cropped, adjusted, and published for the Radio Localized radio show: Mixcloud and Spotify covers, Instagram images, and Mixcloud uploads.

## Ground Rules

- Always preview image edits and get Richard's OK before uploading anything to Mixcloud or Spotify. This includes color tweaks and re-crops, not just new images.
- Richard crops the maps himself. Deliver full, uncropped maps and let him choose the framing; do not auto-crop a batch unless he asks.
- Leave fields blank (descriptions, tags, metadata) rather than speculate.
- Covers are plain map crops. No text on Mixcloud or Spotify covers; text bands are for Instagram only.

## Finding Maps

- Use old, public-domain maps of the episode's place. Sources used so far:
  - Library of Congress, Geography and Map Division (`loc.gov/item/...`). Full JP2 files come from `tile.loc.gov/storage-services/service/gmd/...`.
  - Wikimedia Commons, often scans from the Bibliothèque nationale de France (Gallica).
  - Government open data (Perth came from `catalogue.data.wa.gov.au`).
- Check rights on the item page. LOC Geography and Map Division items with no Rights Advisory are free to use and reuse (credit line: Library of Congress, Geography and Map Division). For Commons files, use the stated license (for example, Public domain, Copyrighted: False).
- Full scans can be enormous. LOC also offers lower-resolution downloads, which are plenty for artwork that displays at about 720x720.
- Deliver each map as a JPEG (quality 90 or 92, kept under about 40 MB, downscaled slightly if needed), named `NN_show_name.jpg` (for example, `45_czechia.jpg`). Name alternatives with `_b` (for example, `38_ohio_b.jpg`).
- Record each map's facts in a `SOURCES.md` next to the files: title, year, maker, created/published, medium, source page URL, and rights/credit. Copy these from the source; do not guess.
- When offering several candidates, show a contact sheet (a few at a time; Richard asked for about 4 at a time) so he can pick.

## Cropping

- Crops must be exactly square (1:1).
- The final display size is about 720x720. Upload at 1500x1500 (downscale larger crops to 1500 max).
- Richard's crops so far were saved over the full map JPEGs in `/Users/gilbert/Music/Radio Localized/`, so keep full originals elsewhere if a re-crop may be needed.
- To re-crop the same area from a full-resolution original, locate Richard's crop in the big map with OpenCV SIFT feature matching plus `cv2.estimateAffinePartial2D`, then cut the matching square from the original.
  - Install: `pip install --break-system-packages --user opencv-python-headless`
- Large scans need `Image.MAX_IMAGE_PIXELS = None` in PIL.

## Adjusting Color

Use PIL `ImageEnhance`, show a preview after each step, and wait for Richard's OK. The Episode 46 (LA Sunshine Pop) cover went through these steps:

1. More contrast and saturation: `Contrast(1.15)`, then `Color(1.2)`.
2. Less yellow (cooler): multiply channels R x 0.95, G x 0.98, B x 1.14 + 8.
3. More saturation: `Color(1.25)`.

Make small changes ("a tad", "a hair") and go one step at a time.

## Mixcloud and Spotify Covers

- Plain square map crop. No text, no bands.
- The same image is used for Mixcloud and Spotify.
- JPEG, 1500x1500 (exactly square).

## Instagram Images

- 1080x1080 PNG, built from the square crop.
- Map toned down so the text reads: `Color(0.78)`, `Brightness(0.88)`, `Contrast(1.05)`.
- Two black bands at 55% opacity:
  - Top band: y 0 to 183.
  - Bottom band: y 839 to 1080.
- Text: Alegreya (regular weight), color RGB (233, 233, 232), centered horizontally.
  - Top band: `Radio Localized`, size 141, centered vertically in the band.
  - Bottom band, two lines centered as a block with a 12 px gap:
    - Line 1: `Episode N:` (for example, `Episode 46:`), size 83.
    - Line 2: the show title (for example, `LA Sunshine Pop`), size 68. If it is wider than 920 px, shrink it (down to size 44) rather than wrap.
- Reference script on Grok Bot's box: `/workspace/radio_localized_art/_work/make_batch1.py` (also writes a 3000px crop, a 640px JPEG under 256 KB, and a `metadata.txt` per episode).
- Reference layout from the approved Philadelphia files: `/workspace/philly_cover/sources/instagram_template.png` and `style_example.png` on the box.

## Uploading to Mixcloud

- Account: `radiolocalized`. App: "Radio Localized Artwork".
- Credentials live on Grok Bot's box, never in this file or in chat:
  - Access token: `/home/box/mixcloud/token.json` (mode 0600).
  - Client secret: environment variable `MIXCLOUD_CLIENT_SECRET`. Never print it.
  - OAuth code exchange script: `/home/box/mixcloud/exchange.py`.
- Show list cache: `/home/box/mixcloud/cloudcasts.json`, a list of `[name, key]` pairs (for example, `["45: Czechia", "/radiolocalized/45-czechia/"]`). Older episodes have irregular keys, so look the key up rather than building it.
- Before replacing a cover, keep a copy of the current one (for example, `/home/box/mixcloud/backup_46_old.jpg`).
- Edit a cover with a multipart POST to:
  - `https://api.mixcloud.com/upload{key}edit/?access_token=...`
  - Send both `picture` (the image file) and `name` (the show's existing title, unchanged). `picture` alone fails with `PostValidationError`.
- Do not send descriptions or tags; leave them as they are (they are currently empty).
- Rate limit: after about 10 quick edits Mixcloud returns `RateLimitException` with a `retry_after` (about 87 seconds). Wait it out, then space edits about 20 seconds apart.
- Confirm each upload succeeded, then report the list of episodes updated.

## Status (November 2026)

- Episodes 31 through 46 on Mixcloud have map covers, except 34 (Orange County), which is not on Mixcloud yet.
- The Philadelphia crop is held until that episode is on Mixcloud. Confirm the episode number with Richard first.
