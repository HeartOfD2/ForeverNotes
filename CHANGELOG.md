# Changelog — ForeverNotes

## 1.0.2 (2027-01-01)

- Fixed: with an outlined font from EllesmereUI, dark text (on a light accent colour or a light theme) was smeared by the black outline; dark text now goes without it.

## 1.0.1 (2026-12-21)

- Improved: clicking a line of a note puts the cursor right there, both on the formatted text and while writing (before, writing always started at the end and only the arrow keys moved the cursor).
- Fixed: deleting a group while keeping its entries no longer takes the entries of the other kind (notes or drawings) out of the group; the group stays while it still holds some.
- Fixed: the "note is full" message no longer shows while a few bytes are still free.

## 1.0.0 (2026-11-14)

First stable release, for the released WoW: Forever client (Interface 16001).

- Fix: deleting a note that another sticky note is docked to no longer raises a Lua error; the docked note stays open
  where it is.
- Fix: long titles, names and reasons with umlauts or other special characters are no longer cut in the middle of a
  character.
- Fix: the import no longer skips a drawing just because an existing drawing with the same title has as many lines; it
  compares the drawings themselves.
- Fix: a new note handed from the mini window to the large window is no longer deleted later by the mini window.
- Fix: `/fnotes note` while the target popup is hidden (turned off, in combat or in an instance) no longer creates an
  empty note that disappears again; the chat says why and where to write the note instead.
- Fix: an action waiting for the end of combat that fails is reported once and no longer runs again after the next
  combat; the other waiting actions still run.
- Fix: a damaged drawing without strokes in the saved data is repaired at login.
- Fix: groups hold notes and drawings. "Delete group and notes" on the Notes page now deletes only the notes (and
  "… and drawings" on the Drawings page only the drawings); a group that still holds entries of the other kind stays,
  and the page says how many.
- Fix: a note holds up to 20,000 bytes. The editor now stops there, shows "Full" and says so in the chat, instead of
  showing more text than is saved.
- Fix: titles, group names and ignore reasons are limited in bytes like the saved data, so the field shows exactly what
  is kept, also with umlauts.
- Fix: opening the ForeverNotes pages in EllesmereUI again no longer builds them anew each time.
- Typing a title no longer saves and redraws all lists on every key; it is saved after a short pause, when the field
  loses focus or when another entry is selected.

## 0.2.0 (2026-11-05)

- **Thirteen themes** instead of seven: Standard, Graphite, Midnight, Frost, Nord, Emerald, Ember, High contrast, Light,
  Rosé, Parchment, Classic and, with EllesmereUI, EllesmereUI. A theme gallery shows them side by side.
- **Theme editor** (Settings › Theme editor): make your own themes from any theme, pick every colour, see the contrast
  live, and share a theme as a code (export / import).
- Every theme was checked for readable contrast; a class or own accent colour is adjusted where it is used as text.
- Fix: dragging the minimap button along the minimap no longer raises a Lua error.
- The look is shared with BeautifulSkins, so both addons draw their windows the same way.

## 0.1.0 (beta)

First release for the World of Warcraft Forever beta (Interface 16001).

### Windows
- The ForeverNotes window (`/forevernotes`, `/fnotes`, or the addon compartment) has every page: Notebook, Players
  and Settings. It can be moved and resized, remembers its size and page, closes with Esc and opens in combat too.
- A button in its title bar switches to the mini window for playing on the side; the mini window has a button back.
- Minimap button: left-click opens ForeverNotes, right-click the mini window, drag to move; can be hidden. The
  addon list entry (addon compartment) behaves the same way; with the EllesmereUI section active, left-click opens it.
- EllesmereUI is optional. With it installed, the same pages can also appear in the EllesmereUI options window,
  section **Notes** (Settings › General › Integrate into EllesmereUI; takes effect after `/reload`).
- Language: automatic (EllesmereUI, else the game), or English / German in the settings.

### Looks
- Themes: Standard (neutral dark, fresh blue), EllesmereUI (while it is installed), Classic, Parchment, Midnight,
  Frost, Light.
- Accent colour for every theme: theme default, EllesmereUI accent, class colour or an own colour (12 quick colours
  or any colour from the colour picker). Buttons, switches, tabs, the popup glow and sticky notes follow it live.
- Font for all texts: EllesmereUI's font (while it is installed), the game's font, Arial Narrow, or the bundled
  Barlow, Fira Sans, Inter and Source Code Pro in regular, semibold and bold. The list shows every name in its font,
  hovering shows a large sample beside it, and the settings page shows a sample sentence in the chosen font.
- Sharp icons at every UI scale (drawn on the screen's pixel grid).
- A blinking cursor in every text field and in the note editor.
- Select text with the mouse: drag over a note's formatted text to start writing with that part selected; the
  selection is drawn in the accent colour in the editor and in every text field.

### Notes, players, drawings
- Notebook with coloured groups, checklists, bullet and numbered lists.
- Player notes with a target popup that can be collapsed and glows when notes exist; last seen time.
- Drawings with pen, eraser, line, rectangle, ellipse, colours, line widths, undo and redo.
- Ignore list with warning sound, chat line, red popup mark and optional sync with the game's ignore list.
- Sticky notes for notes and drawings: fold, lock, resize, dock.
- Export and import as a text code: everything at once, or ticked notes, drawings or player notes (grouped by group
  or player; a group or player ticks all of its notes), optionally with the ignore list.
