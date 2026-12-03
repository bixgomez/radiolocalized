# Radio Localized --- Mixcloud Integration Architecture Notes

## Core Decision

We are separating:

-   **Editing Workflow (Studio)**
-   **Public Playback (Broadcast)**

These are two different systems with different requirements.

------------------------------------------------------------------------

## Editing Workflow (Drupal Admin)

-   Local MP3 files are used.
-   WaveSurfer provides full seek control.
-   Start and end timestamps are captured for every song.
-   Total control is required (forward + backward seeking).
-   No dependency on Mixcloud for editing.

This already works and remains unchanged.

------------------------------------------------------------------------

## Public Playback (Front End)

-   Mixcloud is used for legal distribution of copyrighted material.
-   The embedded Mixcloud player handles licensing.
-   We do NOT attempt to control Mixcloud playback.
-   We assume playback may be restricted (especially for free-tier
    users).
-   We design assuming linear playback only.

Mixcloud is the authority.

------------------------------------------------------------------------

## Interaction Model

### Authoritative Source

Playback time from Mixcloud drives the interface.

### Song Data Model

-   Songs are stored with explicit `start` and `end` times.
-   Timeline may be contiguous but is **not assumed to be perfectly
    contiguous**.
-   Gaps between songs are possible.
-   Each song range is conceptually treated as `[start, end)` (inclusive
    start, exclusive end).

### Active Song Determination

Primary logic:

    currentTime >= start && currentTime < end

However, to account for imperfect data or gaps:

If no song strictly matches the range, we fall back to:

> The most recent song whose `start` time is less than or equal to the
> current time.

This means:

-   Small gaps do not cause the UI to clear.
-   The previous song remains highlighted until the next song begins.
-   The interface remains calm and visually stable.

Playback time always wins.

------------------------------------------------------------------------

## Auto-Highlight Behavior

-   JS polls Mixcloud's `getCurrentTime()`.
-   Determines which song should be active based on the logic above.
-   Highlights that song.
-   Updates the map accordingly.
-   Scrolls into view if needed.
-   Avoids unnecessary DOM updates by tracking the last active index.

------------------------------------------------------------------------

## Clicking a Song (Public Side)

Clicking a song:

-   Expands metadata.
-   Scrolls into view.
-   Moves the map to that song's location.
-   DOES NOT affect playback.

If playback advances into another song range, the UI automatically
re-syncs to the correct active song.

Playback always overrides manual UI inspection.

------------------------------------------------------------------------

## Gap Handling Philosophy

We prioritize smoothness over literal silence fidelity.

If there is a gap between the end of one song and the start of the next:

-   The previous song remains highlighted.
-   The map remains positioned.
-   The UI does not flicker into a "no active song" state.

This ensures:

-   Calm visual behavior.
-   Tolerance for imperfect timestamp data.
-   Resilience to manual edits.

------------------------------------------------------------------------

## Mixcloud User State

-   Embedded player reflects the listener's Mixcloud login state.
-   Premium users may have rewind.
-   Free users may not.
-   We do not detect or depend on user account status.
-   UI remains playback-driven regardless.

------------------------------------------------------------------------

## Architectural Philosophy

Studio (Editing) → Full control\
Broadcast (Public) → Linear stream

We do not attempt to fight Mixcloud limitations. We adapt the interface
to follow playback.

This keeps the system:

-   Legally clean
-   Technically simple
-   UX-consistent
-   Future-proof

------------------------------------------------------------------------

## Future Implementation Notes

-   Poll interval: approximately 250--500ms.
-   Keep sorted array of song ranges.
-   Track last active index to prevent redundant DOM updates.
-   Allow manual UI inspection without overriding playback authority.
-   Normalize missing end times where possible (optional future
    enhancement).

------------------------------------------------------------------------

## Final Model

Mixcloud = master clock\
UI = reflective layer\
Clicks = exploratory only

No seeking.\
No forced jumps.\
No fragile control logic.\
Graceful handling of imperfect timestamp data.

------------------------------------------------------------------------

End of architectural summary.
