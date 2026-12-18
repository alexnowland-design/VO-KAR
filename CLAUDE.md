# VO-KAR (HOI4 mod) + France Civil War content

Hearts of Iron IV mod "VO-KAR Non-Hist" (Steam Workshop id 3849607180), with a large
France civil war expansion built on top. The owner (Alex) is a beginner modder:
explain changes in plain language, short, and say what was and wasn't tested.

## Where things live
- **This repo** = the full mod folder, as it is on Alex's PC. Commit every change here.
- **Alex's PC** (when the device is connected):
  - Mod folder: `C:\Users\VVP333UR\Documents\Paradox Interactive\Hearts of Iron IV\mod\VO-KAR`
  - Logs: `...\Hearts of Iron IV\logs\error.log` (read this after every test)
  - Vanilla game: `C:\Program Files (x86)\Steam\steamapps\common\Hearts of Iron IV`
    (vanilla files, `documentation/*_documentation.md` lists every valid modifier,
    trigger and effect; check names there before using them)
- **Project files**: `/mnt/project-files/VO-KAR.zip` is the full mod zip (Workshop upload).
  Older working copies: `/mnt/project-files/france_civil_war_mod/` (source master,
  `vokar_edits/`, `originals/` backups).

## Delivering a change
1. Edit in this repo, commit, push.
2. Write the changed files straight into Alex's mod folder (stage the PC copy first,
   then commit with its mtime).
3. Rebuild `/mnt/project-files/VO-KAR.zip` from the full mod, minus `gfx/loadingscreens`.
   The loading screens (~580 MB, uncompressed DDS) go in `/mnt/project-files/VO-KAR_loadingscreens.zip`
   (same `VO-KAR/` folder layout): one zip with both is over the project-files size limit.

## Rules (mirror of the project instructions; Alex's settings win if they differ)
- Explain every change to Alex in plain language, and say what was and wasn't tested.
- Never change implemented rules, balance or other existing behaviour without telling Alex
  and getting approval first.
- Point out inconsistencies: policies that don't fit a path, misread history, broken links
  between focuses/events/decisions.
- Be meticulous about research; propose detailed paths, events and decisions. Use every
  available resource (vanilla files and docs on the PC, error.log, web research).
- Keep Alex's `descriptor.mod` exactly (incl. `replace_path="gfx/loadingscreens"`).
- Script `.txt` / `.gfx` / `.gui` / `.asset`: **no BOM**. Localisation `.yml`: UTF-8 **with BOM**.
- Preserve each file's line endings (many VO-KAR files are CRLF).
- European powers get focus factories only in core mainland-Europe states, unless the focus
  is a dedicated colonial / off-continent development focus.
- Focus and idea icons only from Alex's own icon pack: Workshop item 3480919866
  (`/mnt/user-data/uploads/7458e98e-3480919866.zip`, `gfx/interface/goals/*.dds`).
  NOT `/mnt/project-files/FRA.zip`. Lay focuses at least 2 x-units apart in a row.
  No vanilla icons. No Bonaparte icons outside
  Bonapartist paths. Avoid foreign flags in focus trees; use the nation's own flag where fitting.
- Stacking spirits: coloured per-focus descriptions, `§Y` name and `§G` value on each line.
- Never download from YouTube; ask Alex for audio files.
- Check `logs/error.log` after each test before guessing.
- Our own FRA events must stay visible. Unimportant vanilla news events are silenced with
  `hidden = yes # news cut` (vanilla files copied into `events/` for that).

## France civil war content (all prefixed FRA_ unless noted)
- Tags: FCM (Commune), FNS (National State), FRR, FAC, FCA, GCU, ISS, BSS, UOI.
- Focus tree: `common/national_focus/FRA_focus.txt`.
- Game rule `FRA_ai_behavior` (in `common/game_rules/00_game_rules.txt`) picks the AI path.
- Superevents: `events/FRA_superevent_events.txt`, `interface/FRA_superevents.gui`,
  sounds in `sound/FRA_superevents.asset` (registered in `sound/category.asset` → Effects).
- Window/taskbar icon: `gfx/HOI4_icon.bmp` (48×48, 32-bit BMP).
- News bulletin sound: `sound/menu/world_news.wav`.

## Known harmless log noise
- `recruit_character should only happen in game/history files` warnings.
- Vanilla France AI strategy plans asking for old `FRA_ai_behavior` options.
- Errors from vanilla/VO-KAR base files we don't own (e.g. `common/decisions/FRA.txt` SPB).
