# Castborn

WoW addon for castbars, cooldowns and combat tracking. One codebase ships two builds: **TBC Anniversary** (`Castborn.toc`) and **WoW Forever** (`Castborn_Camelot.toc`). Released on CurseForge (project ID `1437587`) and GitHub Releases.

## Game clients

- **TBC Anniversary** is NOT BCC (Burning Crusade Classic). Don't assume they share APIs, TOC interfaces or CurseForge flavour support. Interface `20505`.
- **Forever** is a separate client. Interface `16001`, set in `Castborn_Camelot.toc`; bump it when Forever patches. Its APIs differ again (see "Forever constraints").
- Both builds must keep working. A change for one must not regress the other.

### TBC API notes

- Use CraftFrame APIs (not TradeSkillFrame) for profession windows.
- Bindings.xml is NOT supported. For keybinds use `SetOverrideBindingClick`.
- `GetItemCooldown` and `GetContainerNumSlots` don't exist; use the `C_Container` equivalents.
- `GetSpellInfo` does not return rank; use `GetSpellSubtext()`.
- `IsSpellKnown()` is unreliable for some spells. Don't base anything destructive (such as removing a saved spell) on it.

### Forever constraints

- **Secret values**: in combat (and in dungeons even out of combat), aura data, cooldown times and similar come back as secret values. Test with `issecretvalue(v)` (guard for it being nil) and never compare, do arithmetic on, or branch on a secret. Pass secrets only to the sinks that accept them (`SetAlpha`, `SetVertexColor`, StatusBar values, Cooldown duration objects, FontString `SetText`).
- **No combat log**: registering `COMBAT_LOG_EVENT_UNFILTERED` causes "UI action blocked". `tests/toc_spec.lua` enforces that no Forever-loaded file registers it.
- **Buffs in combat**: addons can't read them, but Blizzard's `AuraContainer` (`CustomAuraContainerTemplate`) can draw them, filtered by spell ID. The Forever proc tracker uses this.
- **Cooldowns**: `C_Spell.GetSpellCooldown`'s times are secret in combat, but its `isActive`/`isOnGCD` flags stay readable.
- **Usability**: `C_Spell.IsSpellUsable` is readable in combat; the Reactive Abilities tracker relies on it. The spell-activation glow event does not reach addons, and `IsSpellOverlayed` returns false.
- `Systems/Compat_Forever.lua` loads straight after `Core.lua`. It sets `Castborn.isForever = true`, recreates TBC globals from `C_Spell`/`C_Item`, and lists option pages for modules Forever doesn't load (`Castborn.unavailableOptions`).

## Architecture

- **Core.lua**: the global `Castborn` table, module registry (`RegisterModule`), event bus (`RegisterCallback` / `FireCallback`), default settings (`CB.defaults`), utilities such as `CreateMasqueButton` and `CreateThrottledUpdater`, and initialisation.
- **Modules/**: feature modules. Each registers itself and hooks the `INIT` and `READY` lifecycle callbacks.
- **Systems/**: cross-cutting systems (options, theme, anchoring, profiles, tutorial, what's new, grid, Masque, bar skins).
- **Data/SpellData.lua**: per-class spell definitions. Entries tagged `tbc = true` or `forever = true` belong to one client only, and `SpellData:ForClient(list)` filters them.

### TBC / Forever split

A shared module puts client-specific behaviour behind small seam methods (for example `ReactiveTracker:IsUsable`, `CooldownTracker:GetSpellCooldownState`). `Modules/X_Forever.lua` overrides those seams. It is loaded only by `Castborn_Camelot.toc`, after `X.lua`, and `tests/toc_spec.lua` checks that ordering. Never list a `_Forever.lua` file in `Castborn.toc`.

### Lifecycle

1. `ADDON_LOADED`: `InitDB()` merges `CB.defaults` into `CastbornDB`, and legacy pixel positions are migrated to percentages.
2. `INIT` callbacks fire, and modules merge their own defaults.
3. `PLAYER_LOGIN`: `READY` callbacks fire after a 0.1s delay.
4. `READY`: modules create frames, register with `TestManager` and start update loops.

### Event bus

Custom events are strings. Common ones:
- `INIT`, `READY`: lifecycle.
- `TEST_MODE`: test/preview mode.
- `RESET_POSITIONS`: reset frame positions.
- `PROFILE_CHANGED`, `SETTINGS_CHANGED`: a profile was applied.
- `PLAYER_CASTBAR_CREATED`: the player castbar frame was created.
- `DETACH_<MODULE>`, `REATTACH_<MODULE>`: castbar anchoring.
- `COOLDOWNS_GLOW_OFF`: turn off the ready glow on every cooldown icon.

## File structure

```
Castborn.toc / Castborn_Camelot.toc   # TBC / Forever builds (share SavedVariables: CastbornDB)
Core.lua
Data/SpellData.lua
Modules/
  CastBars.lua              # Player/target/focus/ToT castbars
  ResourceBars.lua          # Health and power bars
  GCDIndicator.lua          # GCD sweep
  FiveSecondRule.lua        # Mana regen 5-second rule
  SwingTimer.lua            # Main/off/ranged swing bars
  CooldownTracker.lua       # Cooldown groups: settings, API, per-character storage, default loading
  CooldownGroup.lua         # One cooldown group's frames, layout and test mode
  ItemTracker.lua           # Consumable cooldowns, scanned from bags
  InterruptTracker.lua      # Interrupt cooldown (+ lockout on TBC)
  ProcTracker.lua           # Proc/buff icons (TBC only; Forever uses ProcTracker_Forever.lua via AuraContainer)
  ReactiveTracker.lua       # Warrior Overpower/Revenge while usable
  ArmorTracker.lua          # Missing self-buff / blessing / Well Fed reminder
  SealTracker.lua           # Paladin active seal
  ProgressPanel.lua         # XP and reputation panel
  DoTTracker.lua, MultiDoTTracker.lua, TotemTracker.lua, AbsorbTracker.lua   # TBC only
  CooldownText_Forever.lua, CooldownFinish_Forever.lua                      # Forever only
  *_Forever.lua             # Forever seam overrides for the module of the same name
Systems/
  Compat_Forever.lua        # Forever globals shim + unavailable option pages
  APICheck_Forever.lua      # /cbapi probe (ships on Forever)
  Theme.lua                 # Options look, widgets (checkbox, slider)
  Anchoring.lua             # Draggable frames, percentage positioning
  Profiles.lua              # Profiles, import/export
  ClassDefaults.lua         # Per-class first-run module settings
  GridPosition.lua, Masque.lua, BarSkin.lua
  Options.lua               # Options panel
  Config.lua                # ResetPositions, slash commands
  Tutorial.lua, Tutorial_Forever.lua
  WhatsNew.lua              # Changelog popup
tests/                      # busted specs; tests/mocks/wow_api.lua holds the WoW API mocks
```

The root `Castborn.lua` is a saved-variables dump used for in-game test output (`/cbapi` reports). Read it, but never commit it.

## Key patterns

### Adding a module

1. Create `Modules/NewModule.lua`, assign its table to `Castborn.NewModule`, and register `INIT` (merge defaults into `CastbornDB.newmodule`) and `READY` (build frames, `Castborn.TestManager:Register("NewModule", startFn, endFn)`).
2. Call `Castborn:RegisterModule("NewModule", NewModule)` at the end of the file.
3. Add the file to **both** TOCs, or to the Forever TOC only with an `unavailableOptions` entry for TBC-only modules. A `_Forever.lua` override goes in `Castborn_Camelot.toc` only.
4. Wire up the frame: defaults in `CB.defaults`, a key in Core's position-migration list, a key in `Config.lua`'s `ResetPositions` (and apply the frame there), and a Masque group in `Masque.lua` if it uses icons.
5. Options: an entry in `categories` (add `class = "X"` for one class only), a line in `pageSubtitles`, a `moduleBuilders.<key>(parent, db, y)` function, and an entry in the General page's module list.
6. Tutorial: a step in `Tutorial.lua`, with a `configKeyLabels` entry, a `keyForClass` entry if it's class-restricted, a frame case in the highlight lookup, and an `EndTest` call on close.

### Options

`Options:BuildModule(parent, key)` builds a module page; `key` maps to `CastbornDB[key]`, except that the `buffs` page uses `procs`. A page needs entries in both `categories` and `pageSubtitles`, or it never appears in the sidebar. `BuildModule` handles the shared prologue, then calls `moduleBuilders[key]`. Build widgets with `CreateCheckbox`, `CreateSlider`, `CreateButton`, `CreateColorPicker` and `CreateHeader`. `CreateCheckbox` reads `db[key]` directly, so seed a `nil` that should mean "on" with `true` before creating the checkbox.

### Test mode

`TestManager` stores `{ start, stop }` pairs per module. `/cb test` unlocks frames, shows drag indicators and calls each start function. Entering combat locks frames again via `PLAYER_REGEN_DISABLED`. Each module exposes `CB:TestX()` and `CB:EndTestX()`.

### Changelog and What's New

- **`CHANGELOG.md`**: a `**vX.Y.Z**` line at the top with flat bullets beneath. No `##` or `###` headings, which CurseForge renders badly.
- **`Systems/WhatsNew.lua`**: a new table at the top of `changelog`, with `version`, `features` and `fixes` (plus an optional `widget`).

## Conventions

- **Saved variables**: `CastbornDB` is account-wide and shared by every character. Module settings live under `CastbornDB[moduleKey]`.
- **Per-character data** lives in `CastbornDB.characters["Name-Realm"]`, which profiles leave alone (along with `profiles` and `profileKeys`). Cooldown groups are saved there at `PLAYER_LOGOUT` and restored at `INIT`. Anything class-specific has to be stored per character, or it leaks onto alts.
- **Profiles** copy everything in `CastbornDB` except those metadata keys. Applying a profile wipes and replaces the live settings, then fires `PROFILE_CHANGED`.
- **Defaults**: never put lists in a defaults table, because `MergeDefaults` merges lists index by index into the user's own.
- **Positioning**: percentage-based (`xPct`, `yPct`) via `Anchoring.lua`. Legacy `x`/`y` are migrated on load.
- **Naming**: frames use `Castborn_ModuleName` global names. Locals use camelCase.
- **Masque**: icon frames are `Button`s with `Icon`, `Cooldown` and `Normal` aliases (`CB:CreateMasqueButton`).
- **Spelling**: British English in all user-facing text, comments, changelogs, commits and issues.

### SpellData rules

- ProcTracker IDs MUST be the buff/aura spell ID, not the talent or cast ID.
- CooldownTracker IDs are the castable spell ID (what goes on the action bar).
- DoTTracker IDs are the debuff ID (what appears on the target).
- ReactiveTracker IDs are rank 1 castable IDs; they're looked up by name, so every rank counts.
- Account for all ranks, and check for talent vs buff vs cast ID differences. Forever IDs often differ from TBC (some IDs are a different spell entirely), so verify against ForeverDB or in game.

### Nameplates

Never resolve a GUID to a unit token by probing `nameplate1` to `nameplate40`; it's up to ~82 API calls per lookup. Keep a `guid -> unitToken` map fed by `NAME_PLATE_UNIT_ADDED` / `NAME_PLATE_UNIT_REMOVED`, as `GetUnitIdFromGUID` in `Modules/MultiDoTTracker.lua` does. Key removal on the token, because `UnitGUID` may already be nil on removal. Revalidate the token on lookup, because plates get recycled.

## Workflow

- Branch, issue and commit rules are in the global CLAUDE.md. Commit subjects must pass `~/.git-hooks/commit-msg` (`type(scope): description`, at most 72 characters), and that includes merge commits.
- `main` requires a review. Squash-merge with `gh pr merge N --squash --admin --delete-branch` once CI is green and the user has said to merge.
- Before closing an issue, add a plain comment explaining what was done.
- `CLAUDE.md` is tracked; changes to it go through the normal branch, issue and PR flow, and `.pkgmeta` keeps it out of the release package. `docs/` is gitignored and local-only: design notes go in `docs/plans/`, research in `docs/research/`.

## Testing

- **luacheck**: `.\luacheck.exe .` from the project root (the binary is in the repo).
- **busted**: specs in `tests/` run in CI on every push and PR. busted is NOT installed locally, so push and read the CI log (`gh run view <id> --log`). Load modules in specs with `dofile` after `require("tests.mocks.wow_api")`, and set `Castborn.isForever = true` before loading `_Forever` files.
- **In game**: `/cb test` for test mode, `/cbapi` (Forever) for the API probe report. The installed addon in `World of Warcraft\_forever_\Interface\AddOns\Castborn` is a plain copy (normally CurseForge's), not a link to this repo. Ask before overwriting it, and back it up first.

## Release

Follow `RELEASE.md` (or the `/release` skill). Merge PRs to main first, then bump `CB.version` in `Core.lua` and update `CHANGELOG.md`, `WhatsNew.lua` and, if features changed, `CURSEFORGE.md`. The user pastes `CURSEFORGE.md` into CurseForge themselves. Commit `chore(release): bump version to X.Y.Z`, tag `vX.Y.Z` on main, and push both. The TOCs keep `@project-version@`, which the BigWigs packager fills in.

## Debugging

- When the user reports a visual bug, ask exactly what they see before guessing the cause.
- On Forever, if something can't be seen in combat, probe in game first with a short `/run` line that prints the value (and whether it's secret), before building on an assumption.
- When a fix causes a regression, revert straight away rather than iterating forward on a broken state.
- When resuming a session, don't re-explore the whole codebase; ask what changed.

## Dependencies

- **Masque** (optional): icon skinning.
- **LibSharedMedia-3.0** (optional): extra bar textures and fonts.
- No required libraries.
