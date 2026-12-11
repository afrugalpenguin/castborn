# Changelog

**v8.14.2**

- Cooldowns: switching to a character of a different class no longer resets its cooldown group to the defaults. Your spell order and any spells you unticked are now kept

**v8.14.1**

- Unlocking frames with /cb unlock now shows the player, target, target-of-target and focus castbars so you can move them. Before, they disappeared straight away
- Unlocking frames no longer shows extra copies of the armour reminder icon left over from earlier rebuilds

**v8.14.0**

- New Reactive Abilities tracker for Warriors: Overpower and Revenge get their own movable icons, shown only while you can use them (after a dodge, block or parry) and hidden once used or once the window closes. Pick which to show and their size in Options > Reactive. Works on TBC and Forever
- Cooldowns: each character now keeps its own cooldown groups and the spells in them, so groups made on one character no longer appear on your others. Each character keeps a copy of its current groups the first time it logs in after this update
- Cooldowns: default spells belonging to another class (or another race's racial) are now cleared out of your groups automatically. Spells you added yourself are kept, so remove any that came across from another character by hand
- Forever: Overpower is no longer in the Warrior proc list, as Forever gives it no buff to track. The new Reactive Abilities tracker shows it instead

**v8.13.0**

- Armour Reminder: the Paladin blessing reminder now accepts any blessing (Might, Wisdom, Kings or Sanctuary, including Greater versions), so swapping blessings no longer shows one as missing. The dropdown, now called Blessing icon, only picks the icon shown before a blessing has been seen
- Forever: around 80 Forever class spells with a real cooldown are now in the default cooldown lists. TBC defaults are unchanged
- Forever: Warriors get Shield Bash as their interrupt from level 12, before Pummel
- Forever: TBC-only cooldowns, racials, armours and seals no longer appear, and spell IDs that mean a different spell on Forever (such as Cold Snap and Ice Block) now track the right one
- Forever: the armour reminder no longer shows a blank icon before it has seen the buff

**v8.12.0**

- Cooldowns: drag rows on the Cooldowns page up and down to reorder spells. A gold line shows where the row will land, and the arrow buttons still work
- Cooldowns: the new Arrange on screen button opens the preview, where you can drag icons into order too
- GCD Indicator: new Anchor to Swing Timer option puts the GCD bar directly above your swing timer, for melee who rarely see the castbar. If the 5 Second Rule also sits on the swing timer, it stacks above the GCD bar. Saved per class, off by default
- Forever: Swift Judgement and Templar's Bulwark are now in the Paladin cooldown list
- Forever: Divine Illumination, Avenging Wrath and Avenger's Shield no longer appear in the Paladin cooldown list, as they are TBC talents
- Forever: the Add Custom Spell ID box takes seven-digit spell IDs, so dropping a Forever spell such as Swift Judgement on it works

**v8.11.0**

- Proc Tracker: choose which procs to track. The Proc Tracker page lists your class's procs with a tick box each, so you can switch off one you don't want, such as Poised
- Proc Tracker: add your own procs by spell ID, or by dropping a spell from your spellbook or an action bar, and remove them again
- Forever: switching a proc on or off now takes effect straight away, even in combat

**v8.10.2**

- The Armour Tracker and Absorb Tracker checkboxes on the main options page now take effect straight away, without a reload
- Multi-DoT Tracker: Max Targets now sets how many targets the panel shows, up to 10. It used to have no effect, always showing five
- Multi-DoT Tracker: changing the nameplate indicator size or position now applies at once

**v8.10.1**

- Paladins: the missing-aura alert no longer shows while Retribution Aura rank 5, or rank 3 of the Shadow, Frost or Fire Resistance Aura, is up
- Enable Armour Tracker now turns the tracker on or off straight away, without a reload
- Removed the Anchor to Castbar option from pages where it did nothing (Armour, Totems, Absorbs, Items, Seals, Multi-DoT, Progress, Interrupt). It appeared after dragging those frames

**v8.10.0**

- Armour Reminder can now remind you to eat: a Well Fed alert for every class, shown in dungeons and raids by default, or always, or in raids only
- A missing-buff alert now bounces in when it appears, then pulses with a red glow until the buff is back. Turn it off with Animate Alert on the Armour page
- Cooldown icons dim, like the action bars, when the spell can't be cast for some other reason (such as Judgement with no seal up), and don't glow as ready until it can
- Forever: Blizzard's own cooldown bars are hidden while the cooldown tracker is on, with an option to keep them. Blizzard's buff bars are left alone

**v8.9.0**

- Cooldown icons turn blue, like the action bars, when you don't have enough mana, rage or energy to cast them, and don't glow as ready until you can

**v8.8.0**

- Progress panel: the XP bar turns blue while you're rested, like Blizzard's
- Progress panel: a reputation you gain now shows for 12 seconds and fades out, rather than staying for ten minutes. Hover it to keep it on screen, and click it to pin it

**v8.7.0**

- New Progress panel: a small floating window with your experience and reputations, in place of Blizzard's XP and reputation bars, which it hides while switched on and puts back when switched off
- XP row: level, percentage and XP to go, with rested XP as a lighter fill. After a couple of minutes it adds your XP per hour and time to level
- Reputation rows: your watched faction, coloured by standing, with the amount to the next standing and what you've gained this session. Pin more reputations on the new Progress options page; pinned reputations are kept per character, so alts don't share them
- A reputation you gain is added to the panel for ten minutes, highlighted once. Click it to pin it
- Collapse the panel to thin bars (hover a bar for its details), start it collapsed if you like, and fade it in combat. The collapse button only appears when you mouse over the panel
- Using Bartender4? Its Status Tracking Bar is Bartender's own, so switch it off in /bt4 if you only want the Progress panel
- The tutorial has a new Progress panel step

**v8.6.0**

- Cooldown Tracker: Exorcism is now tracked for paladins. While it's ready it glows when your target is Undead or Demon, and is dimmed for any other target or none, so you can see at a glance whether it can be used. Works in combat on Forever too

**v8.5.1**

- Seal Tracker (Forever): no longer errors in dungeons, where auras can't be read even out of combat. It follows your seal casts there instead

**v8.5.0**

- Proc Tracker (Forever): tracks Unsealed Wrath. The stored-seal buffs (Echo of Righteousness, Command, Fury, Justice, Wisdom and Light) now show in combat with their stack count, up to 3

**v8.4.0**

- 5 Second Rule (Forever): the bar is back. Forever hides your mana from addons, so the timer now starts when you finish casting a spell that costs mana. A free cast, such as under Clearcasting, still starts it
- 5 Second Rule: new Anchor to Swing Timer option puts the bar above your swing timer, for melee who rarely see the castbar. On by default for paladins; other classes stay on the castbar, and each class keeps its own choice
- Proc Tracker (Forever, with Masque): changing Icon Size now resizes the icon, rather than only moving it
- Proc Tracker (Forever): the timer now sits under the icon, so the stack count no longer covers it

**v8.3.0**

- Hide Blizzard Castbars (on the player castbar page) now also hides Blizzard's target and focus castbars, on TBC and Forever. It's on by default, so after updating you'll only see Castborn's target and focus castbars; untick it and /reload to bring Blizzard's back

**v8.2.0**

- Cooldown groups: split your cooldowns into up to 8 groups, each with its own position, icon size, spacing, icons per row and grow direction, and its own Masque group
- Manage groups from Options > Cooldowns: group tabs, + New group, rename, delete, reorder, and a Move to menu on each spell
- New Centre grow direction for cooldown groups, which keeps each row centred as icons come and go
- While the options are open, an empty cooldown group shows placeholder slots so you can find and place it
- New Resource Bars: your health and power bars in one movable frame, with class or custom colours, several text formats, and always / in combat / faded visibility (TBC and Forever)
- Castbars and resource bars can now wear a Masque skin (Use Masque skin on Look & Feel, off by default), or pick a built-in Bar Skin without Masque
- Forever: the Proc Tracker is back, drawn by Blizzard's own aura display so it works in combat
- Forever: the proc list now matches Forever's talents for every class. Spells Forever never teaches are gone, and new procs such as Heating Up, Fingers of Frost, Holy Purpose, Eclipse, Elemental Devastation, Redoubt, Quick Strikes and Overpower are tracked
- Grow Down is gone from the cooldown options, as it looked the same as Grow Right; saved Grow Down settings become Grow Right
- Your existing cooldown settings move into the new Main group automatically
- Importing profiles from this version into an older version of Castborn, or downgrading after updating, is not supported

**v8.1.3**

- Forever: targeting a party member no longer throws an endless castbar error
- Forever: the armour reminder no longer throws errors in dungeons, where your buffs cannot be read even out of combat

**v8.1.2**

- Changing the cooldown icon size now resizes the icons straight away, without a reload
- Changing a Background Colour in the options now shows straight away on castbars and the swing timer, and the GCD, 5 Second Rule and Interrupt backgrounds now use their colour setting
- In test mode, dragging a cooldown icon forwards now drops it where the preview showed it, instead of one slot short
- In test mode, dragging cooldown icons now picks the right slot with Vertical Layout, and with Grow Up across more than one row
- In test mode, the drag marker now sits on the edge of the target slot when cooldowns grow left
- In test mode, the sample trinket icons now stay visible instead of disappearing straight away
- In test mode, the cooldown strip's drag area now fits all the test icons

**v8.1.1**

- Paladins now get a cooldown icon for Divine Protection, next to Divine Shield (existing characters pick it up automatically)

**v8.1.0**

- The What's New window, Test Mode and Grid panels now match the gilded options window
- The changelog (in What's New and on the Changelog page) is easier to read, with New, Changed and Fixed sections
- Drag labels on unlocked frames are now gold plates
- The tutorial has been overhauled: a gilded panel that fits each step, progress markers, a gold highlight around each frame, rewritten steps, and Open Options and Test Mode buttons at the end
- On Forever, the tutorial now covers Cooldown Text
- Fixed the What's New text stacking on top of itself when the window was opened again

**v8.0.0**

- A completely redesigned options window: a dark, gilded "book of settings" with cut-corner controls, a gold bookmark ribbon for the page you're on, and a title and short description on every page
- New fonts bundled with Castborn (Cormorant Garamond and Source Sans 3), so the options look the same on every client
- Restyled checkboxes (click the label too), sliders with a diamond knob, gold and red buttons, framed colour swatches, dropdowns, text boxes and scrollbars
- The Castbars page now has Player, Target, Focus and Target of Target tabs instead of one long page
- Creating, copying, deleting and importing profiles now uses a Castborn dialog instead of Blizzard's pop-ups
- Tidier spell and item lists, with dividers, gold arrows to reorder and a red cross to remove
- Fixed the Add box on the Item Tracker page being cut off at the left
- New project page and screenshots

**v7.9.2**

- Fixed test previews started from an options page (such as Test Seal) staying on screen after the options window is closed

**v7.9.1**

- Fixed colour pickers in the options erroring or not opening on Forever
- Fixed every action button playing the cooldown finish effect at once after casting spells back to back

**v7.9.0**

- Cooldown text on Forever: styled countdown numbers on your action bars (Blizzard's bars and Bartender4) and on Castborn's cooldown and item icons, scaled to each button, with no number on the GCD
- Cooldown numbers change colour as they count down: white, then yellow under a minute, then red under 5 seconds (colours can be changed)
- Choose an effect for when a cooldown comes back: Pulse, Burst or Flash, with a Preview button, in the new Cooldown Text options page
- Fixed the armour reminder on Forever staying up after you rebuff in combat

**v7.8.0**

- Swing timer on Forever: main-hand, off-hand and ranged bars driven by the game's own swing event, with a glowing spark, a flash when each swing lands and a soft fade when it ends
- On Forever, swing bars dim and their text turns red when your target is out of auto-attack range
- On Forever, a running swing adjusts to haste changes and restarts when you swap weapons

**v7.7.0**

- New option in Options > Armour: "Always remind me about Righteous Fury", for paladins who tank without Improved Righteous Fury or are still levelling
- On Forever the Righteous Fury reminder now appears when Improved Righteous Fury is talented
- Fixed the Armour icon size setting: it now resizes every alert icon, scales the warning mark, and works with Masque
- Fixed cooldowns on Forever showing under the wrong name (Cold Snap, Ice Block, Death Wish, Sweeping Strikes, Lightning Mastery)
- Fixed the druid interrupt tracker on Forever, which now tracks Feral Charge
- On Forever, Blessing of Sanctuary is no longer offered in the armour reminder, because Forever does not have it

**v7.6.1**

- Fixed the Seal Tracker on Forever hiding your seal, and showing the no-seal warning, after each Judgement. Judgement does not consume the seal on Forever
- Fixed the Seal Tracker icon size setting having no effect when Masque skins the icon
- The Forever tutorial no longer mentions Blessing of Sanctuary, which Forever does not have

**v7.6.0**

- The tutorial now works on Forever (/cb tutorial)
- The tutorial only shows the modules your class and game version can use, and the step counter counts only those steps
- New tutorial step for the Seal Tracker, and separate steps for the Absorb and Armour trackers

**v7.5.0**

- The Seal Tracker now warns when no seal is up: the icon turns red with a "!" so you can reseal, including before a pull
- New options on the Seals page: turn the warning off, or only warn in combat

**v7.4.0**

- New Seal Tracker for paladins: shows your active seal as an icon with a swipe and countdown for its remaining time, and hides when no seal is up. Configure it in Options > Seals
- Works on TBC Anniversary and Forever, including Forever's new Seal of Fury. On Forever it follows your seal and Judgement casts during combat, because Blizzard hides buff data from addons there

**v7.3.0**

- The armour reminder now works on Forever. It checks your buffs out of combat and keeps its state during a fight, because Blizzard hides buff data from addons in combat there
- On Forever the paladin Righteous Fury reminder is not shown yet, because the talent check it needs is not available

**v7.2.0**

- The item tracker now works on Forever, showing counts and cooldowns for your tracked potions, gems and other items
- On Forever, /cbapi reports which game data addons can read, to help with testing

**v7.1.0**

- The interrupt tracker now works on Forever, showing your interrupt cooldown on its bar and on the target and focus castbars
- On Forever the interrupt lockout timer is not shown, because Blizzard blocks the combat log there, and its option is hidden
- On Forever, if a cast's interruptibility is hidden, the bar turns yellow for any cast. The castbar's shield still shows whether it can be interrupted

**v7.0.0**

- Castborn now supports World of Warcraft: Forever. The same download works on both TBC Anniversary and Forever
- On Forever: player, target, focus and target-of-target castbars, the GCD indicator, and the cooldown tracker with trinket cooldowns
- On Forever, Blizzard hides some combat data from addons, so a few things differ: no spark or latency overlay on castbars whose timings are hidden, short cooldowns may also show the ready glow, and Earth Shield and Water Shield charges are not shown
- Not yet available on Forever: DoT and multi-DoT trackers, swing timer, totems, absorbs, procs, armour reminder, interrupt tracker, item tracker and the five-second rule bar. Their option pages are hidden there. Nothing changes on TBC Anniversary
- Fixed the cooldown ready glow so it also shows on the Forever client

**v6.7.5**

- Multi-DoT tracker now looks up enemy nameplates directly instead of checking all 40 nameplate slots each time, cutting a large amount of repeated work when several enemies are dotted
- Internal reorganisation of the options code, with no change to any setting

**v6.7.4**

- Updated internal testing and build tooling (no gameplay changes)

**v6.7.3**

- Fixed Reset Positions stopping partway through and leaving some frames unreset if a module's defaults were missing
- Removed internal development files (release checklist and a stray image) from the addon package

**v6.7.2**

- Fixed an error when opening the options window (/cb) that stopped the What's New window from appearing

**v6.7.1**

- Fixed 5 Second Rule and custom cooldown spells resetting when switching between characters of different classes

**v6.7.0**

- Added width and height sliders to Interrupt Tracker options
- Added attach-to-castbars mode — interrupt cooldown icons appear on target/focus castbars
- Added ready glow option for attached interrupt icons
- Added Show Interrupt Bar toggle to hide the standalone bar when using attached mode
- Fixed frame leak when toggling attach/detach mode repeatedly
- Fixed attached icons not appearing when toggling attach mode during test mode

**v6.6.0**

- Added trinket proc tracking toggle — show or hide shared trinket procs separately from class procs
- Added Power of Arcanagos proc tracking for all classes
- Fixed castbar spell icon appearing faded due to backdrop layer overlap

**v6.5.0**

- Added Quagmirran's Eye proc tracking (Spell Haste) for all classes

**v6.4.0**

- Added Shadowflame (T4 4pc) proc tracking for warlocks — shows whether the shadow or fire damage bonus procced

**v6.3.1**

- Improved reliability of Proc Tracker and Armour Tracker in raids and parties by adding periodic fallback scanning

**v6.3.0**

- Added Consecration to Paladin cooldown tracker
- Fixed IsSpellKnown not detecting ranked spells when the player knows a different rank

**v6.2.0**

- Paladin armour tracker now warns when no aura is active, using the Devotion Aura icon

**v6.1.0**

- Warlock armour tracker now shows two alerts: missing armour buff and no pet summoned
- Pet alert uses the Fel Domination icon as a neutral indicator

**v6.0.1**

- Fixed BigWigs packaging creating duplicate uploads

**v6.0.0**

- Vertical icon layout option for Cooldowns, Procs, and Item Tracker with grow up/down directions

**v5.9.0**

- Item Tracker — track inventory consumables (potions, bandages, engineering items) with count overlays and cooldown display
- Drag items from bags to add them to the Item Tracker
- Correctly shows charges for items like mana gems

**v5.8.2**

- Fixed duplicate GitHub releases per version tag

**v5.8.1**

- Fixed duplicate CurseForge releases per version

**v5.8.0**

- Custom spell tracking — add any spell ID to the cooldown tracker for tracking trinkets, consumables, engineering items, and more
- Cooldown tracker now supports up to 20 icons with configurable row wrapping (Icons Per Row setting)

**v5.7.0**

- Added all TBC racial cooldowns to the cooldown tracker (Stoneform, Escape Artist, Shadowmeld, Perception, Blood Fury, War Stomp, Berserking, Will of the Forsaken, Arcane Torrent)

**v5.6.4**

- Improved reliability of Hide Blizzard Castbar option when other addons reinitialise frames on zone transitions

**v5.6.3**

- Fixed castbar randomly disappearing or misbehaving when clipping casts or quickly cancelling and recasting

**v5.6.2**

- Fixed armour tracker test icon not disappearing when closing options panel

**v5.6.1**

- Updated tutorial to explain paladin blessing and Righteous Fury tracking

**v5.6.0**

- Paladin missing buff tracker — alerts when your selected blessing or Righteous Fury is missing
- Blessing dropdown in options — choose which blessing to track (Might, Wisdom, Kings, or Sanctuary)
- Righteous Fury tracked automatically when Improved Righteous Fury is talented
- Cooldown and proc tracker icons are now fully click-through
- Fixed test previews not clearing when closing options panel

**v5.5.0**

- Totem Tracker buff-based party check — "not affected" list now checks actual buff presence instead of range estimate
- Tutorial lockout example in the interrupt tracker step
- Performance improvements — table reuse in hot paths, cached PlayerUsesMana, reduced castbar safety poll, nameplate scanning optimised for tracked targets only
- Refactored shared Masque button factory, anchor callbacks, lock/unlock helpers, and options scroll content
- Fixed position keys, removed dead code, fixed IsSpellKnown fallback
- Fixed profile switching leaving stale keys
- Added `/cb debug totems` command for inspecting totem buff state

**v5.4.0**

- Totem Tracker solo range indicator — optional single dot showing you're in range of your own beneficial totems when not grouped

**v5.3.0**

- Proc Tracker grow direction option — choose Grow Right, Grow Left, or Grow from Centre in Proc Tracker settings

**v5.2.1**

- Fixed BigWigs packager producing duplicate CurseForge uploads

**v5.2.0**

- Castbar colour pickers — global and per-castbar bar colour options in the Castbars settings page
- Per-module background colour pickers for all modules
- Frame appearance system — individual background alpha, show/hide borders
- Global bar font picker in Look & Feel options with LSM support
- Global bar texture picker in Look & Feel options with LSM support
- Tutorial consolidated from 19 steps to 13 with interactive checkboxes
- Appearance customisation step in the welcome tutorial
- Frames are now fully click-through when locked (cooldowns, procs, anchored frames)
- Widened drag header padding so longer labels fit comfortably
- DoT and Totem trackers now respect the show borders setting
- Fixed spell icons showing as grey squares without Masque installed
- Fixed bgOpacity migration for interrupt and multi-DoT trackers

**v4.20.0**

- Full Masque skinning support for all icon-bearing modules (CastBars, InterruptTracker, DoTTracker, TotemTracker, MultiDoTTracker, ArmorTracker)
- Each module has its own Masque group for independent skin control

**v4.19.0**

- Added Armor Tracker — shows an alert icon when your armor self-buff is missing (Mage, Warlock, Priest)

**v4.18.1**

- Fixed Masque skinning for Proc Tracker and Absorb Tracker icons

**v4.18.0**

- Added Absorb Tracker step to the welcome tutorial
- Updated positioning tutorial step with Ctrl+Shift+Click hide tip

**v4.17.1**

- Updated README with Absorb Tracker and Ctrl+Shift hide feature

**v4.17.0**

- Ctrl+Shift+Click on a module header while unlocked temporarily hides it, making it easier to position overlapping frames
- Hidden frames restore automatically when locking or on next unlock

**v4.16.1**

- Fixed absorb tracker cooldown sweep flickering rapidly when taking damage

**v4.16.0**

- Absorb Tracker now supports all TBC absorb spells: Mana Shield, Fire Ward, Frost Ward, Shadow Ward, Sacrifice, and Power Word: Shield
- Multiple simultaneous absorbs display as a row of icons with configurable grow direction
- Power Word: Shield from healers is now tracked on any class
- School-specific absorbs (Fire/Frost/Shadow Ward) show spell-school-coloured borders
- Absorb Tracker available for all classes, not just Mage
- Added spacing and grow direction options to Absorb Tracker settings
- Switched release packaging to BigWigs packager for CurseForge + GitHub

**v4.15.1**

- Fixed absorb tracker not updating remaining value when taking damage

**v4.15.0**

- New Absorb Tracker module for Mages — shows Ice Barrier remaining absorb as a circular shield icon with radial sweep drain
- Shield icon dims and border shifts from blue to red as absorb is consumed
- Absorb amount and duration timer displayed on the shield
- Tooltip scanning for accurate absorb values (accounts for spell power)
- Absorb Tracker options page with size slider (Mage only)

**v4.14.0**

- Nameplate indicators now show the DoT spell icon instead of a plain coloured square
- Nameplate indicator default position moved to Bottom to avoid overlapping debuff icons
- Nameplate indicators now disabled by default (opt-in via options)
- Added position dropdown (Top/Bottom/Left/Right) to Nameplate Indicator options
- Fixed water elemental timer briefly renewing on pet despawn

**v4.13.2**

- Arcane Blast stacking debuff now tracked in Proc Tracker for Mages
- Proc Tracker now scans player debuffs in addition to buffs

**v4.13.1**

- Fixed proc icon size slider not working (was writing to wrong DB table)

**v4.13.0**

- Persistent pulsing glow on proc icons for the full buff duration
- Icon size slider (20–56) in Proc Tracker options
- Show Proc Glow toggle in Proc Tracker options

**v4.12.0**

- Water Elemental pet timer in Proc Tracker for Mages — shows a 45s countdown icon when the pet is summoned

**v4.11.1**

- Fixed castbars and module options pages not scrolling properly due to narrow scroll child width
- Options window widened to prevent slider value text from being clipped

**v4.11.0**

- Global background opacity slider in Look & Feel options
- Options window widened for better slider visibility

- Removed per-module opacity slider from DoT tracker (replaced by global setting)

**v4.10.2**

- Sliders now display clean numeric values (e.g. "0.75" instead of raw floats for decimal steps)

**v4.10.1**

- Castbars options page now scrolls when content exceeds container height
- DoT tracker spacing slider now provides immediate visual feedback
- Added bar height and width sliders to DoT tracker options
- Totem tracker bar height and spacing sliders now provide immediate visual feedback
- Added width slider to totem tracker options
- Multi-dot tracker row text no longer overflows at large row heights
- Fixed FSR default width (220) not matching player castbar / GCD default width (250)

**v4.10.0**

- Width and height sliders for target, focus, and target-of-target castbars
- Width and row height sliders for multi-dot tracker
- Player castbar height slider now also updates shield and font sizes

**v4.9.0**

- Trinket cooldown tracking — equipped trinkets with "Use:" effects now show above the cooldown tracker, with a toggle in options

**v4.8.1**

- Added Holy Concentration Clearcasting proc for Priests

**v4.8.0**

- Proc tracker now matches buffs by name as a fallback, handling rank mismatches gracefully

- Fixed Combustion, Vengeance, Seal of Command, Enrage, Flurry, and Slice and Dice procs not appearing (wrong spellIds)
- Removed Thrill of the Hunt from proc tracker (not a trackable buff)

**v4.7.4**

- Fixed Backlash proc not appearing in proc tracker (was using talent spellId instead of buff spellId)

**v4.7.3**

- Fixed newly added procs not appearing for existing users until settings were reset

**v4.7.2**

- Fixed multi-DoT nameplate indicator disappearing after briefly flashing

**v4.7.1**

- Added Symbol of Hope to cooldown tracker for Draenei priests

**v4.7.0**

- Added Gift of the Naaru to cooldown tracker for Draenei characters (all classes)
- Added racial cooldown support system for race-specific abilities

**v4.6.3**

- Fixed totem tracker party member indicators showing all raid members instead of only the shaman's party subgroup

**v4.6.2**

- Fixed Lua error spam when Earth Shield or Water Shield buff was active (incorrect UnitBuff API usage)
- Increased max displayed cooldowns from 8 to 12 to support all class cooldown lists

**v4.6.1**

- Added missing interrupts for Druid (Feral Charge), Priest (Silence), and Hunter (Silencing Shot)
- Added missing cooldowns across all classes: defensive, utility, and PvP abilities
- Added warlock curses (Tongues, Elements, Recklessness, Weakness) to DoT tracker
- Added Deep Wounds, Wyvern Sting DoT, Explosive Trap DoT, Crippling Poison, and Mind-numbing Poison to DoT tracker

**v4.6.0**

- **Cooldown Drag-and-Drop UX**: Massively improved visual feedback when reordering cooldowns
  - Dragged icon now follows cursor instead of being constrained in place
  - Other icons smoothly shift positions in real-time to show where icon will fit
  - Golden glow effect and move cursor overlay on dragged icon for clarity
  - Other icons dim to 40% and desaturate during drag to create clear contrast
  - Enhanced insertion markers: thicker blue line (4px) with glow, plus slot highlight box
- **Shaman Cooldowns**: Added missing spells to default tracker
  - Earth Shield
  - Water Shield
  - Heroism (Alliance)
  - Bloodlust (Horde)

- Drag headers now positioned above frames instead of overlaying content
- Reduced drag header size for less intrusion when unlocked/in test mode

**v4.5.0**

- Cooldown icon order is now customisable: drag icons to reorder in test mode
- Options panel: up/down arrows to reorder cooldowns (replaces alphabetical sorting)
- What's New: animated swap demo for the cooldown reorder feature
- Tutorial: updated Cooldown Tracker step with reorder instructions

**v4.4.0**

- Added "Show Spell Rank" option for player castbar (displays rank like "Frostbolt (Rank 7)")

**v4.3.0**

- Totem Tracker: Added party coverage indicator showing who's in range (●●●○○)
- Green when all party members buffed, yellow for partial, hidden for offensive totems

**v4.2.0**

- Added "Hide Tradeskill Casts" option for player castbar (hides crafting progress)

- Added luacheck static analysis with GitHub Actions CI
- Added unit test framework (busted) with tests for Core, Anchoring, and Profiles
- Fixed code quality issues (removed dead code, improved table-empty checks)

**v4.1.3**

- Added Totem Tracker to onboarding tutorial (Shaman only)

**v4.1.2**

- Fixed `/cb lock` not dismissing the test mode panel

**v4.1.1**

- Totem Tracker now sorts by soonest to expire (most urgent at top)

**v4.1.0**

- Totem Tracker (Shaman): Track active totems with duration bars
- Bar-based UI showing remaining time for each totem element (Fire, Earth, Water, Air)
- Mouseover tooltip shows party members NOT in range of beneficial totems
- Offensive totems (Searing, Magma, etc.) skip party coverage display
- Test mode available for all classes to preview the feature

- Drag indicators now use a compact handle at the top of frames
- Allows tooltips to work while frames are unlocked
- Test mode automatically unlocks frames for positioning

**v4.0.0**

- Profile Management UI: Create, copy, delete, and switch between profiles
- Import/Export: Share profiles with other players via encoded strings
- Per-character profile selection with shared profile storage

**v3.3.1**

- DoT Tracker now uses SpellData for colours instead of duplicated local tables
- Fixed modules listening for non-existent PLAYER_CASTBAR_READY event (now uses PLAYER_CASTBAR_CREATED)

- All modules now use consistent RegisterModule() pattern
- Removed unused global functions from FiveSecondRule and GCDIndicator

**v3.3.0**

- Interrupt Tracker: Track Target/Focus now highlights bar yellow when interrupt opportunity available
- Multi-DoT Tracker: Sort by Time option (enabled by default, sorts by urgency)

- Renamed "Buff Tracker" to "Proc Tracker" in options
- Fixed Proc Tracker "Show Timers" checkbox not working (was saving to wrong key)
- Fixed castbar Show Icon/Time/Spell Name/Latency toggles requiring reload
- All castbar display options now apply immediately when changed

**v3.2.2**

- Multi-DoT nameplate indicator now only shows on the most urgent target (lowest DoT timer)

- Fixed Warlock Shadow Trance (Nightfall) proc not being tracked correctly

**v3.2.1**

- Fixed Lua error in Multi-DoT nameplate indicators

**v3.2.0**

- Multi-DoT Tracker: Added nameplate indicators showing DoT timers directly on enemy nameplates
- Helps identify which mob needs attention when multiple mobs share the same name
- Works with Plater and default nameplates

**v3.1.6**

- Fixed procs and cooldowns not loading correctly when switching between characters of different classes

**v3.1.5**

- Hide ToT castbar when target is self-targeting (prevents redundant castbar display)

**v3.1.4**

- Added Summon Water Elemental to Mage cooldown options

**v3.1.3**

- Improved castbar and GCD state handling during rapid casting/key presses

**v3.1.2**

- Fixed castbar getting stuck on screen when opening the world map during a cast

**v3.1.1**

- Fixed Ice Barrier (and other multi-rank talent spells) not being tracked by the Cooldown Tracker

**v3.1.0**

- Cooldown Tracker: added Icon Size, Spacing, and Grow Left options
- Cooldown Tracker: test mode now shows your actual configured spells
- Module options pages now scroll when content overflows

- Fixed missing cooldowns (Ice Barrier, Icy Veins) not appearing in options or tracker
- Removed dead "Show Icons" option that had no effect

**v3.0.0**

- Cooldown Tracker: per-spell enable/disable checkboxes (replaces unused Min Duration slider)

**v2.8.2**

- Improved default positions: DoT tracker now mirrors cooldowns (right of castbar), Multi-DoT next to it

**v2.8.1**

- Frames now auto-lock when entering combat (prevents getting stuck in test mode)

**v2.8.0**

- Added "Changelog" menu item in options (under Profiles) with scrollable version history
- Multi-DoT Tracker: Ctrl+Click on a row to target that mob (requires visible nameplate)

- Multi-DoT Tracker now shows actual debuff durations instead of hardcoded values (fixes Polymorph showing wrong time)

**v2.7.0**

- Cooldown tracker now auto-merges new default spells when addon updates (no more missing spells after upgrades)
- Added "What's New" overlay that shows changelog when opening `/cb` after an addon update

**v2.6.12**

- Implemented "Anchor to Castbar" for DoT Tracker, Swing Timer, and Proc Tracker
- All anchorable modules now properly follow the player castbar when moved

- Fixed `/cb reset` not resetting Swing Timer and other modules with anchoring

- Reorganised README with clearer sections and added missing commands

**v2.6.11**

- Fixed options sliders sliding vertically instead of horizontally
- Improved slider aesthetics with progress fill bar and native WoW thumb
- Exclude self-casts from non-player castbars (target/ToT/focus no longer show your casts when those units are you)

**v2.6.10**

- Added Fear Ward to Priest cooldown tracking

**v2.6.9**

- Added Holy Fire to Priest Multi-DoT tracking

**v2.6.8**

- Added all ranks of Druid DoTs (Moonfire, Insect Swarm, Rake, Rip)

**v2.6.7**

- Added all ranks of Warlock DoTs (Corruption, Immolate, Curse of Agony, Curse of Doom, Unstable Affliction, Siphon Life)
- Removed Sunfire (not in TBC)

**v2.6.6**

- Added Vampiric Touch to Priest Multi-DoT tracking

**v2.6.5**

- Added all ranks of Shadow Word: Pain and Devouring Plague for Priest Multi-DoT tracking

**v2.6.4**

- Fixed proc tracker icons showing as grey boxes (draw layer issue)

**v2.6.3**

- Proc tracker duration now updates smoothly every 0.1s instead of only on buff changes

**v2.6.2**

- Fixed CurseForge changelog display

**v2.6.1**

- Added Ice Barrier to Mage default cooldowns

**v2.6.0**

- Added default cooldown tracking for Druid, Shaman, Hunter, Rogue, and Warrior
- All 9 classes now have default cooldowns configured

**v2.5.1**

- Added Ice Block to Mage default cooldowns
- Fixed upgrade migration so existing users get new default cooldowns

**v2.5.0**

- Added default cooldown tracking for Mage, Priest, Warlock, and Paladin
- Cooldown tracker now automatically shows class-relevant abilities (Cold Snap, Icy Veins, etc.)

**v2.4.2**

- Profiles section now shows "Coming Soon" (not yet implemented)

**v2.4.1**

- Updated Interface version for TBC Anniversary (2.5.5)

**v2.4.0**

- Removed duplicate "Enabled" checkboxes from individual module settings
- Module enable/disable toggles now only on General screen to avoid confusion

**v2.3.1**

- Fixed CurseForge showing incorrect version number

**v2.3.0**

- Player castbar now uses class colours by default
- Added "Look & Feel" section in options with class colours toggle
- Added divider in options menu to separate module settings from appearance/profiles

**v2.2.0**

- Added option to hide default Blizzard cast bar (under Player Castbar settings)

**v2.1.0**

- Adjusted default positions for target-of-target and focus castbars to avoid overlap with action bars
- Fixed release zip containing lowercase folder name causing addon to fail to load

**v2.0.0**

- Player, target, focus, and target-of-target castbars
- GCD indicator
- Five Second Rule tracker
- Swing timers (mainhand, offhand, ranged)
- DoT tracker
- Multi-DoT tracker
- Cooldown tracker
- Proc tracker
- Interrupt tracker

- Fixed combat log API for TBC Anniversary (use CombatLogGetCurrentEventInfo)
- Fixed options panel sliders not displaying
- Multi-DoT tracker now shows with 1+ targets (was 2+)
- Multi-DoT tracker hides current target (only shows other targets)
- Multi-DoT bar no longer overflows container
- Multi-DoT layout: icons first, then mob name
- Multi-DoT name positioning is now dynamic based on number of dots
- Added Frostbolt slow to tracked spells for Mage
- Added C_Timer.After fallback for addon initialization

- `/cb` - Open options
- `/cb unlock` - Unlock frames
- `/cb lock` - Lock frames
- `/cb test` - Test mode
- `/cb reset` - Reset positions
