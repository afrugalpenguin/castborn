--[[
    Castborn - What's New System
    Shows changelog when users open options after an addon update
]]

local WhatsNew = {}
Castborn.WhatsNew = WhatsNew

local whatsNewFrame = nil

--------------------------------------------------------------------------------
-- Changelog Data (embedded for last several versions)
--------------------------------------------------------------------------------

local changelog = {
    {
        version = "8.14.2",
        features = {},
        fixes = {
            "Cooldowns: switching between characters of different classes no longer resets your spell order or unticked spells",
        },
    },
    {
        version = "8.14.1",
        features = {},
        fixes = {
            "Unlocking frames (/cb unlock) now shows the castbars so you can move them",
            "Unlocking frames no longer shows extra copies of the armour reminder icon",
        },
    },
    {
        version = "8.14.0",
        features = {
            "Reactive Abilities: Warriors see Overpower and Revenge while they can use them (Options > Reactive)",
            "Cooldowns: each character keeps its own cooldown groups",
        },
        fixes = {
            "Cooldowns: another class's default spells no longer carry over into your groups",
            "Forever: Overpower moved from the proc list to the new Reactive Abilities tracker",
        },
    },
    {
        version = "8.13.0",
        features = {
            "Armour Reminder: any Paladin blessing now counts, so swapping Wisdom for Kings no longer shows it as missing",
            "Forever: around 80 Forever class cooldowns added to the default lists",
            "Forever: Warriors get Shield Bash as their interrupt from level 12",
        },
        fixes = {
            "Forever: TBC-only cooldowns, racials, armours and seals no longer appear",
            "Forever: the armour reminder no longer shows a blank icon before it has seen the buff",
        },
    },
    {
        version = "8.12.0",
        features = {
            "Cooldowns: drag rows on the Cooldowns page, or icons on screen, to reorder spells",
            "GCD Indicator: new Anchor to Swing Timer option, with the 5 Second Rule stacking above it",
            "Forever: Swift Judgement and Templar's Bulwark added to the Paladin cooldown list",
        },
        fixes = {
            "Forever: TBC-only Paladin talents no longer show in the cooldown list",
            "Forever: the Add Custom Spell ID box takes seven-digit spell IDs",
        },
    },
    {
        version = "8.11.0",
        features = {
            "Proc Tracker: tick or untick each of your class's procs to choose what it tracks",
            "Proc Tracker: add your own procs by spell ID or by dropping a spell from your spellbook",
            "Forever: proc changes take effect straight away, even in combat",
        },
        fixes = {},
    },
    {
        version = "8.10.2",
        features = {},
        fixes = {
            "Armour and Absorb Tracker checkboxes on the main options page work without a reload",
            "Multi-DoT Tracker: Max Targets now sets how many targets show, up to 10",
            "Multi-DoT Tracker: nameplate indicator size and position changes apply at once",
        },
    },
    {
        version = "8.10.1",
        features = {},
        fixes = {
            "Paladins: the missing-aura alert no longer shows with Retribution Aura rank 5 or rank 3 resistance auras up",
            "Enable Armour Tracker takes effect straight away, without a reload",
            "Removed the Anchor to Castbar option from pages where it did nothing",
        },
    },
    {
        version = "8.10.0",
        features = {
            "Armour Reminder alerts you when you're not Well Fed, for every class",
            "Missing-buff alerts bounce in and pulse with a red glow until the buff is back",
            "Cooldown icons dim when the spell can't be cast, such as Judgement with no seal",
            "Forever: Blizzard's cooldown bars are hidden while the cooldown tracker is on",
        },
        fixes = {},
    },
    {
        version = "8.9.0",
        features = {
            "Cooldown icons turn blue when you can't afford them, and only glow as ready once you can",
        },
        fixes = {},
    },
    {
        version = "8.8.0",
        features = {
            "Progress panel: the XP bar turns blue while you're rested",
            "Progress panel: reputations you gain show for 12 seconds and fade out; hover to keep one, click to pin it",
        },
        fixes = {},
    },
    {
        version = "8.7.0",
        features = {
            "New Progress panel: your XP and reputations in one floating window, replacing Blizzard's XP and reputation bars",
            "XP per hour and time to level, and reputation gained this session",
            "Pin reputations per character in Options > Progress; reputations you gain show for ten minutes, click one to keep it",
            "Collapse the panel to thin bars with details on hover, and fade it in combat",
        },
        fixes = {},
    },
    {
        version = "8.6.0",
        features = {
            "Exorcism is tracked for paladins: it glows on Undead and Demon targets and dims on anything else",
        },
        fixes = {},
    },
    {
        version = "8.5.1",
        features = {},
        fixes = {
            "Seal Tracker on Forever no longer errors in dungeons, where auras are hidden even out of combat",
        },
    },
    {
        version = "8.5.0",
        features = {
            "Proc Tracker on Forever shows Unsealed Wrath's stored seals (Echo of ...) with their stack count",
        },
        fixes = {},
    },
    {
        version = "8.4.0",
        features = {
            "5 Second Rule is back on Forever: it starts when you finish casting a spell that costs mana",
            "5 Second Rule can sit above the swing timer (Anchor to Swing Timer); on by default for paladins",
        },
        fixes = {
            "Proc Tracker icons now resize with the Icon Size slider when skinned by Masque",
            "Proc timers sit under the icon, so the stack count no longer covers them",
        },
    },
    {
        version = "8.3.0",
        features = {
            "Hide Blizzard Castbars now also hides Blizzard's target and focus castbars",
        },
        changes = {
            "On by default: untick it on the player castbar page and /reload to bring them back",
        },
        fixes = {},
    },
    {
        version = "8.2.0",
        features = {
            "Cooldown groups: up to 8 groups, each with its own position, layout and Masque group",
            "Manage cooldown groups from Options > Cooldowns: tabs, new, rename, delete, reorder and Move to",
            "A Centre grow direction for cooldown groups",
            "Empty cooldown groups show placeholder slots while the options are open",
            "Resource Bars: your health and power bars in one movable frame",
            "Castbars and resource bars can wear a Masque skin, or a built-in Bar Skin",
            "Forever: the Proc Tracker is back, and works in combat",
            "Forever: the proc list now matches Forever's talents for every class",
        },
        changes = {
            "Grow Down is gone from the cooldown options; saved Grow Down becomes Grow Right",
            "Existing cooldown settings move into the new Main group automatically",
            "Importing profiles from this version into an older version, or downgrading, is not supported",
        },
        fixes = {},
    },
    {
        version = "8.1.3",
        features = {},
        fixes = {
            "Forever: targeting a party member no longer throws an endless castbar error",
            "Forever: the armour reminder no longer throws errors in dungeons",
        },
    },
    {
        version = "8.1.2",
        features = {},
        fixes = {
            "Changing the cooldown icon size now resizes the icons straight away",
            "Background Colour changes show straight away on castbars and the swing timer, and the GCD, 5 Second Rule and Interrupt backgrounds now use their colour setting",
            "Test mode: dragging a cooldown icon forwards now drops it where the preview showed it",
            "Test mode: dragging cooldown icons picks the right slot with Vertical Layout and multi-row Grow Up",
            "Test mode: the drag marker sits on the target slot's edge when cooldowns grow left",
            "Test mode: the sample trinket icons stay visible",
            "Test mode: the cooldown drag area fits all the test icons",
        },
    },
    {
        version = "8.1.1",
        features = {},
        fixes = {
            "Paladins now get a cooldown icon for Divine Protection, next to Divine Shield",
        },
    },
    {
        version = "8.1.0",
        features = {
            "The What's New window, Test Mode and Grid panels now match the gilded options window",
            "A clearer changelog, with New, Changed and Fixed sections",
            "Gold drag labels on unlocked frames",
            "An overhauled tutorial: gilded panel, progress markers, gold highlights, rewritten steps, and Open Options and Test Mode buttons at the end",
            "On Forever, the tutorial now covers Cooldown Text",
        },
        fixes = {
            "What's New text no longer stacks on top of itself when the window is opened again",
        },
    },
    {
        version = "8.0.0",
        features = {
            "A completely redesigned options window: a dark, gilded book of settings",
            "New bundled fonts, cut-corner controls and a gold bookmark for the open page",
            "Castbars page tabs: Player, Target, Focus and Target of Target",
            "Profiles now use a Castborn dialog for new, copy, delete and import",
            "Tidier spell and item lists with reorder arrows",
        },
    },
    {
        version = "7.9.2",
        fixes = {
            "Test previews from an options page (such as Test Seal) no longer stay on screen after closing options",
        },
    },
    {
        version = "7.9.1",
        fixes = {
            "Colour pickers in the options now open on Forever",
            "Casting spells back to back no longer makes every button play the finish effect",
        },
    },
    {
        version = "7.9.0",
        features = {
            "Cooldown text on Forever: styled numbers on your action bars (including Bartender4) and Castborn icons",
            "Cooldown numbers change colour as they count down: white, yellow under a minute, red under 5 seconds",
            "Choose a Pulse, Burst or Flash effect for when a cooldown comes back (Options > Cooldown Text)",
        },
        fixes = {
            "Armour reminder on Forever now clears when you rebuff in combat",
        },
    },
    {
        version = "7.8.0",
        features = {
            "Swing timer on Forever, with a glowing spark, a flash on each swing and a soft fade",
            "Forever swing bars dim when your target is out of range",
            "Forever swing timer adjusts to haste changes and weapon swaps",
        },
    },
    {
        version = "7.7.0",
        features = {
            "New option: always remind paladins about Righteous Fury, even without Improved Righteous Fury",
            "Righteous Fury reminder now works on Forever when Improved Righteous Fury is talented",
        },
        fixes = {
            "Armour icon size now resizes every alert icon and works with Masque",
            "Cooldowns on Forever now show under the right spell names",
            "Druid interrupt tracker now works on Forever (Feral Charge)",
            "Blessing of Sanctuary is no longer offered on Forever",
        },
    },
    {
        version = "7.6.1",
        fixes = {
            "Seal Tracker on Forever no longer hides your seal after Judgement",
            "Seal Tracker icon size now works with Masque",
        },
    },
    {
        version = "7.6.0",
        features = {
            "The tutorial now works on Forever (/cb tutorial)",
            "The tutorial only shows the modules your class and game version can use",
            "New tutorial step for the Seal Tracker",
        },
    },
    {
        version = "7.5.0",
        features = {
            "The Seal Tracker now warns when no seal is up, including before a pull. You can turn it off or limit it to combat in Options > Seals",
        },
    },
    {
        version = "7.4.0",
        features = {
            "New Seal Tracker for paladins: shows your active seal with a swipe for its remaining time. Configure it in Options > Seals",
            "Works on TBC Anniversary and Forever, including Forever's new Seal of Fury",
        },
    },
    {
        version = "7.3.0",
        features = {
            "The armour reminder now works on Forever. It checks your buffs out of combat and keeps its state during a fight",
        },
    },
    {
        version = "7.2.0",
        features = {
            "The item tracker now works on Forever, showing counts and cooldowns for your tracked potions, gems and other items",
        },
    },
    {
        version = "7.1.0",
        features = {
            "The interrupt tracker now works on Forever, showing your interrupt cooldown on its bar and on the target and focus castbars",
            "On Forever the interrupt lockout timer is not shown, because Blizzard blocks the combat log there",
        },
    },
    {
        version = "7.0.0",
        features = {
            "Castborn now supports World of Warcraft: Forever. The same download works on both TBC Anniversary and Forever",
            "On Forever: player, target, focus and target-of-target castbars, the GCD indicator, and the cooldown tracker with trinket cooldowns",
            "Not yet available on Forever: DoT trackers, swing timer, totems, absorbs, procs, armour reminder, interrupt and item trackers, and the five-second rule bar. Nothing changes on TBC Anniversary",
        },
        fixes = {
            "Fixed the cooldown ready glow so it also shows on the Forever client",
        },
    },
    {
        version = "6.7.5",
        fixes = {
            "Multi-DoT tracker now looks up enemy nameplates directly instead of checking all 40 nameplate slots each time, cutting a large amount of repeated work when several enemies are dotted",
            "Internal reorganisation of the options code, with no change to any setting",
        },
    },
    {
        version = "6.7.4",
        fixes = {
            "Updated internal testing and build tooling (no gameplay changes)",
        },
    },
    {
        version = "6.7.3",
        fixes = {
            "Fixed Reset Positions stopping partway through and leaving some frames unreset if a module's defaults were missing",
            "Removed internal development files from the addon package",
        },
    },
    {
        version = "6.7.2",
        fixes = {
            "Fixed an error when opening the options window (/cb) that stopped the What's New window from appearing",
        },
    },
    {
        version = "6.7.1",
        fixes = {
            "Fixed 5 Second Rule and custom cooldown spells resetting when switching between characters of different classes",
        },
    },
    {
        version = "6.7.0",
        features = {
            "Added width and height sliders to Interrupt Tracker options",
            "Added attach-to-castbars mode — interrupt cooldown icons appear on target/focus castbars",
            "Added ready glow option for attached interrupt icons",
            "Added Show Interrupt Bar toggle to hide the standalone bar when using attached mode",
        },
        fixes = {
            "Fixed frame leak when toggling attach/detach mode repeatedly",
            "Fixed attached icons not appearing when toggling attach mode during test mode",
        },
    },
    {
        version = "6.6.0",
        features = {
            "Added trinket proc tracking toggle — show or hide shared trinket procs separately from class procs",
            "Added Power of Arcanagos proc tracking for all classes",
        },
        fixes = {
            "Fixed castbar spell icon appearing faded due to backdrop layer overlap",
        },
    },
    {
        version = "6.5.0",
        features = {
            "Added Quagmirran's Eye proc tracking (Spell Haste) for all classes",
        },
        fixes = {},
    },
    {
        version = "6.4.0",
        features = {
            "Added Shadowflame (T4 4pc) proc tracking for warlocks — shows whether the shadow or fire damage bonus procced",
        },
        fixes = {},
    },
    {
        version = "6.3.1",
        features = {},
        fixes = {
            "Improved reliability of Proc Tracker and Armour Tracker in raids and parties by adding periodic fallback scanning",
        },
    },
    {
        version = "6.3.0",
        features = {
            "Added Consecration to Paladin cooldown tracker",
        },
        fixes = {
            "Fixed IsSpellKnown not detecting ranked spells when the player knows a different rank",
        },
    },
    {
        version = "6.2.0",
        features = {
            "Paladin armour tracker now warns when no aura is active, using the Devotion Aura icon",
        },
        fixes = {},
    },
    {
        version = "6.1.0",
        features = {
            "Warlock armour tracker now shows two alerts: missing armour buff and no pet summoned",
        },
        fixes = {},
    },
    {
        version = "6.0.1",
        features = {},
        fixes = {
            "Fixed BigWigs packaging creating duplicate uploads",
        },
    },
    {
        version = "6.0.0",
        features = {
            "Vertical icon layout option for Cooldowns, Procs, and Item Tracker with grow up/down directions",
        },
        fixes = {},
    },
    {
        version = "5.9.0",
        features = {
            "Item Tracker — track inventory consumables (potions, bandages, engineering items) with count overlays and cooldown display",
            "Drag items from bags to add them to the Item Tracker",
            "Correctly shows charges for items like mana gems",
        },
        fixes = {},
    },
    {
        version = "5.8.2",
        features = {},
        fixes = {
            "Fixed duplicate GitHub releases per version tag",
        },
    },
    {
        version = "5.8.1",
        features = {},
        fixes = {
            "Fixed duplicate CurseForge releases per version",
        },
    },
    {
        version = "5.8.0",
        features = {
            "Custom spell tracking — add any spell ID to the cooldown tracker for trinkets, consumables, engineering items, and more",
            "Cooldown tracker now supports up to 20 icons with configurable row wrapping",
        },
        fixes = {},
    },
    {
        version = "5.7.0",
        features = {
            "All TBC racial cooldowns now tracked — Stoneform, Escape Artist, Shadowmeld, Perception, Blood Fury, War Stomp, Berserking, Will of the Forsaken, and Arcane Torrent",
        },
        fixes = {},
    },
    {
        version = "5.6.4",
        features = {},
        fixes = {
            "Improved reliability of Hide Blizzard Castbar option when other addons reinitialise frames on zone transitions",
        },
    },
    {
        version = "5.6.3",
        features = {},
        fixes = {
            "Fixed castbar randomly disappearing or misbehaving when clipping casts or quickly cancelling and recasting",
        },
    },
    {
        version = "5.6.2",
        features = {},
        fixes = {
            "Fixed armour tracker test icon not disappearing when closing options panel",
        },
    },
    {
        version = "5.6.1",
        features = {},
        fixes = {
            "Updated tutorial to explain paladin blessing and Righteous Fury tracking",
        },
    },
    {
        version = "5.6.0",
        features = {
            "Paladin missing buff tracker — alerts when your selected blessing or Righteous Fury is missing",
            "Blessing dropdown in options — choose which blessing to track (Might, Wisdom, Kings, or Sanctuary)",
            "Righteous Fury tracked automatically when Improved Righteous Fury is talented",
            "Cooldown and proc tracker icons are now fully click-through",
        },
        fixes = {
            "Fixed test previews not clearing when closing options panel",
        },
    },
    {
        version = "5.5.0",
        features = {
            "Totem Tracker buff-based party check — checks actual buff presence instead of range",
            "Tutorial lockout example in the interrupt tracker step",
            "Performance improvements across multiple modules",
        },
        fixes = {
            "Fixed position keys and IsSpellKnown fallback",
            "Fixed profile switching leaving stale keys",
        },
    },
    {
        version = "5.4.0",
        features = {
            "Totem Tracker solo range indicator — shows a single dot when not grouped",
        },
        fixes = {},
    },
    {
        version = "5.3.0",
        features = {
            "Proc Tracker grow direction — choose Grow Right, Grow Left, or Grow from Centre",
        },
        fixes = {},
    },
    {
        version = "5.2.0",
        features = {
            "Castbar colour pickers — global and per-castbar bar colour options",
            "Per-module background colour pickers for all modules",
            "Frame appearance system — individual background alpha, show/hide borders",
            "Global bar font picker in Look & Feel options with LSM support",
            "Global bar texture picker in Look & Feel options with LSM support",
            "Tutorial consolidated from 19 steps to 13 with interactive checkboxes",
            "Frames are now fully click-through when locked",
        },
        fixes = {
            "Fixed spell icons showing as grey squares without Masque installed",
        },
    },
    {
        version = "4.20.0",
        features = {
            "Full Masque skinning support for all icon-bearing modules — CastBars, Interrupt, DoTs, Totems, Multi-DoT, and Armour Tracker",
            "Each module has its own Masque group for independent skin control",
        },
        fixes = {},
    },
    {
        version = "4.19.0",
        features = {
            "Armour Tracker — shows an alert icon when your armour self-buff is missing (Mage, Warlock, Priest)",
        },
        fixes = {},
    },
    {
        version = "4.18.1",
        features = {},
        fixes = {
            "Fixed Masque skinning for Proc Tracker and Absorb Tracker icons",
        },
    },
    {
        version = "4.18.0",
        features = {
            "Absorb Tracker added to the welcome tutorial",
            "Positioning tutorial now mentions Ctrl+Shift+Click to hide overlapping frames",
        },
        fixes = {},
    },
    {
        version = "4.17.0",
        features = {
            "Ctrl+Shift+Click module headers while unlocked to temporarily hide them for easier positioning",
        },
        fixes = {},
    },
    {
        version = "4.16.1",
        features = {},
        fixes = {
            "Fixed absorb tracker cooldown sweep flickering rapidly when taking damage",
        },
    },
    {
        version = "4.16.0",
        features = {
            "Absorb Tracker supports all TBC absorb spells with multi-icon display",
            "Power Word: Shield from healers tracked on any class",
            "School-specific absorbs show spell-school-coloured borders",
            "Configurable grow direction and spacing for absorb icons",
        },
        fixes = {},
    },
    {
        version = "4.15.1",
        features = {},
        fixes = {
            "Fixed absorb tracker not updating remaining value when taking damage",
        },
    },
    {
        version = "4.15.0",
        features = {
            "New Absorb Tracker for Mages — shows Ice Barrier remaining absorb as a shield icon with radial drain",
            "Shield dims and border shifts blue to red as absorb is consumed",
        },
        fixes = {},
    },
    {
        version = "4.14.0",
        features = {
            "Nameplate indicators now show the DoT spell icon instead of a plain square",
            "Added position dropdown (Top/Bottom/Left/Right) to Nameplate Indicator options",
        },
        fixes = {
            "Fixed water elemental timer briefly renewing on pet despawn",
        },
    },
    {
        version = "4.13.2",
        features = {
            "Arcane Blast stacking debuff tracked in Proc Tracker for Mages",
        },
        fixes = {},
    },
    {
        version = "4.13.1",
        features = {},
        fixes = {
            "Fixed proc icon size slider not working",
        },
    },
    {
        version = "4.13.0",
        features = {
            "Persistent pulsing glow on proc icons for the full buff duration",
            "Icon size slider and glow toggle in Proc Tracker options",
        },
        fixes = {},
    },
    {
        version = "4.12.0",
        features = {
            "Water Elemental pet timer in Proc Tracker for Mages",
        },
        fixes = {},
    },
    {
        version = "4.11.1",
        features = {},
        fixes = {
            "Fixed castbars options page not scrolling to show all sections",
        },
    },
    {
        version = "4.11.0",
        features = {
            "Global background opacity slider in Look & Feel options",
        },
        fixes = {},
    },
    {
        version = "4.10.2",
        features = {},
        fixes = {
            "Sliders now display clean numeric values for decimal step sizes",
        },
    },
    {
        version = "4.10.1",
        features = {},
        fixes = {
            "Castbars options page now scrolls when content overflows",
            "DoT and totem tracker sliders now provide immediate visual feedback",
            "Added bar height and width sliders to DoT and totem tracker options",
            "Multi-dot tracker row text no longer overflows at large row heights",
            "Fixed FSR default width not matching castbar/GCD default width",
        },
    },
    {
        version = "4.10.0",
        features = {
            "Width and height sliders for target, focus, and target-of-target castbars",
            "Width and row height sliders for multi-dot tracker",
        },
        fixes = {},
    },
    {
        version = "4.9.0",
        features = {
            "Trinket cooldown tracking — equipped trinkets with \"Use:\" effects now show above the cooldown tracker",
        },
        fixes = {},
    },
    {
        version = "4.8.1",
        features = {
            "Holy Concentration Clearcasting proc now tracked for Priests",
        },
        fixes = {},
    },
    {
        version = "4.8.0",
        features = {
            "Proc tracker now matches buffs by name as a fallback for rank mismatches",
        },
        fixes = {
            "Fixed Combustion, Vengeance, Seal of Command, Enrage, Flurry, and Slice and Dice procs not appearing",
            "Removed Thrill of the Hunt (not a trackable buff)",
        },
    },
    {
        version = "4.7.4",
        features = {},
        fixes = {
            "Fixed Backlash proc not appearing in proc tracker",
        },
    },
    {
        version = "4.7.3",
        features = {},
        fixes = {
            "Fixed newly added procs not appearing for existing users until settings were reset",
        },
    },
    {
        version = "4.7.2",
        features = {},
        fixes = {
            "Fixed multi-DoT nameplate indicator disappearing after briefly flashing",
        },
    },
    {
        version = "4.7.1",
        features = {
            "Symbol of Hope now tracked in cooldowns for Draenei priests",
        },
        fixes = {},
    },
    {
        version = "4.7.0",
        features = {
            "Gift of the Naaru now tracked in cooldowns for Draenei characters (all classes)",
        },
        fixes = {},
    },
    {
        version = "4.6.3",
        features = {},
        fixes = {
            "Fixed totem tracker showing raid-wide indicators instead of party-only",
        },
    },
    {
        version = "4.6.2",
        features = {},
        fixes = {
            "Fixed Lua error spam when Earth Shield or Water Shield buff was active",
            "Increased max displayed cooldowns from 8 to 12",
        },
    },
    {
        version = "4.6.1",
        features = {},
        fixes = {
            "Added missing interrupts for Druid, Priest, and Hunter",
            "Added missing cooldowns across all classes (defensive, utility, PvP)",
            "Added warlock curses, Deep Wounds, trap/sting DoTs, and rogue utility poisons to DoT tracker",
        },
    },
    {
        version = "4.6.0",
        features = {
            "Enhanced cooldown drag-and-drop: icons follow cursor, smooth real-time repositioning, golden glow on dragged icon",
            "Added missing Shaman cooldowns: Earth Shield, Water Shield, Heroism, Bloodlust",
            "Drag headers now positioned above frames for better visibility",
        },
        fixes = {},
    },
    {
        version = "4.5.0",
        features = {
            "Cooldown icon order is now customizable: drag icons in test mode or use up/down arrows in options",
        },
        fixes = {},
        widget = "cooldown_reorder_demo",
    },
    {
        version = "4.4.0",
        features = {
            "Added 'Show Spell Rank' option for player castbar",
        },
        fixes = {},
    },
    {
        version = "4.3.0",
        features = {
            "Totem Tracker: Party coverage indicator shows who's in range",
        },
        fixes = {},
    },
    {
        version = "4.2.0",
        features = {
            "Added 'Hide Tradeskill Casts' option for player castbar",
        },
        fixes = {},
    },
    {
        version = "4.1.3",
        features = {
            "Added Totem Tracker to onboarding tutorial (Shaman only)",
        },
        fixes = {},
    },
    {
        version = "4.1.2",
        features = {},
        fixes = {
            "Fixed /cb lock not dismissing test mode panel",
        },
    },
    {
        version = "4.1.1",
        features = {},
        fixes = {
            "Totem Tracker now sorts by soonest to expire (most urgent at top)",
        },
    },
    {
        version = "4.1.0",
        features = {
            "Totem Tracker (Shaman): Track active totems with duration bars",
            "Mouseover shows party members NOT in range of beneficial totems",
            "Test mode available for all classes to preview",
        },
        fixes = {
            "Drag indicators now use compact handle (tooltips work while unlocked)",
            "Test mode automatically unlocks frames for positioning",
        },
    },
    {
        version = "4.0.0",
        features = {
            "Profile Management UI: Create, copy, delete, and switch between profiles",
            "Import/Export: Share profiles with other players via encoded strings",
            "Per-character profile selection with shared profile storage",
        },
        fixes = {},
    },
    {
        version = "3.3.1",
        features = {},
        fixes = {
            "DoT Tracker now uses SpellData for colours (internal cleanup)",
            "Fixed modules listening for non-existent PLAYER_CASTBAR_READY event",
        },
    },
    {
        version = "3.3.0",
        features = {
            "Interrupt Tracker: Track Target/Focus highlights bar yellow when interrupt opportunity available",
            "Multi-DoT Tracker: Sort by Time option (sorts targets by urgency)",
        },
        fixes = {
            "Renamed Buff Tracker to Proc Tracker in options",
            "Fixed Proc Tracker Show Timers checkbox not working",
            "Fixed castbar Show Icon/Time/Spell Name/Latency toggles requiring reload",
        },
    },
    {
        version = "3.2.2",
        features = {
            "Multi-DoT nameplate indicator now only shows on the most urgent target (lowest DoT timer)",
        },
        fixes = {
            "Fixed Warlock Shadow Trance (Nightfall) proc not being tracked correctly",
        },
    },
    {
        version = "3.2.1",
        features = {},
        fixes = {
            "Fixed Lua error in Multi-DoT nameplate indicators",
        },
    },
    {
        version = "3.2.0",
        features = {
            "Multi-DoT Tracker: Added nameplate indicators showing DoT timers directly on enemy nameplates",
            "Helps identify which mob needs attention when multiple mobs share the same name",
        },
        fixes = {},
    },
    {
        version = "3.1.6",
        features = {},
        fixes = {
            "Fixed procs and cooldowns not loading correctly when switching between characters of different classes",
        },
    },
    {
        version = "3.1.5",
        features = {},
        fixes = {
            "Hide ToT castbar when target is self-targeting (prevents redundant castbar display)",
        },
    },
    {
        version = "3.1.4",
        features = {
            "Added Summon Water Elemental to Mage cooldown options",
        },
        fixes = {},
    },
    {
        version = "3.1.3",
        features = {},
        fixes = {
            "Improved castbar and GCD state handling during rapid casting/key presses",
        },
    },
    {
        version = "3.1.2",
        features = {},
        fixes = {
            "Fixed castbar getting stuck on screen when opening the world map during a cast",
        },
    },
    {
        version = "3.1.1",
        features = {},
        fixes = {
            "Fixed Ice Barrier (and other multi-rank talent spells) not being tracked by the Cooldown Tracker",
        },
    },
    {
        version = "3.1.0",
        features = {
            "Cooldown Tracker: added Icon Size, Spacing, and Grow Left options",
            "Cooldown Tracker: test mode now shows your actual configured spells",
            "Module options pages now scroll when content overflows",
        },
        fixes = {
            "Fixed missing cooldowns (Ice Barrier, Icy Veins) not appearing in options or tracker",
        },
    },
    {
        version = "3.0.0",
        features = {
            "Cooldown Tracker: per-spell enable/disable checkboxes in options (choose exactly which cooldowns to track)",
        },
        fixes = {
            "Removed unused Min Duration slider from Cooldown Tracker options",
        },
    },
    {
        version = "2.9.0",
        features = {
            "Cooldown icons now show a subtle golden glow when abilities become ready, drawing attention to available cooldowns",
            "Added \"Cooldowns Glow\" toggle under Look & Feel > Effects to enable/disable the ready glow",
        },
        fixes = {
            "Removed Multi-DoT click-to-target feature (TargetUnit is a Blizzard-protected action that cannot be called from addon code in combat)",
        },
    },
    {
        version = "2.8.2",
        features = {},
        fixes = {
            "Improved default positions: DoT tracker now mirrors cooldowns, Multi-DoT next to it",
        },
    },
    {
        version = "2.8.1",
        features = {},
        fixes = {
            "Frames now auto-lock when entering combat (prevents getting stuck in test mode)",
        },
    },
    {
        version = "2.8.0",
        features = {
            "Added \"Changelog\" menu item in options (under Profiles) with scrollable version history",
        },
        fixes = {
            "Multi-DoT Tracker now shows actual debuff durations instead of hardcoded values",
        },
    },
    {
        version = "2.7.0",
        features = {
            "Cooldown tracker now auto-merges new default spells when addon updates (no more missing spells after upgrades)",
            "Added \"What's New\" overlay that shows changelog when opening /cb after an addon update",
        },
        fixes = {},
    },
    {
        version = "2.6.12",
        features = {
            "Implemented \"Anchor to Castbar\" for DoT Tracker, Swing Timer, and Proc Tracker",
            "All anchorable modules now properly follow the player castbar when moved",
        },
        fixes = {
            "Fixed /cb reset not resetting Swing Timer and other modules with anchoring",
        },
    },
    {
        version = "2.6.11",
        features = {},
        fixes = {
            "Fixed options sliders sliding vertically instead of horizontally",
            "Improved slider aesthetics with progress fill bar and native WoW thumb",
            "Exclude self-casts from non-player castbars",
        },
    },
    {
        version = "2.6.10",
        features = {},
        fixes = { "Added Fear Ward to Priest cooldown tracking" },
    },
    {
        version = "2.6.9",
        features = {},
        fixes = { "Added Holy Fire to Priest Multi-DoT tracking" },
    },
    {
        version = "2.6.8",
        features = {},
        fixes = { "Added all ranks of Druid DoTs (Moonfire, Insect Swarm, Rake, Rip)" },
    },
    {
        version = "2.6.7",
        features = {},
        fixes = {
            "Added all ranks of Warlock DoTs (Corruption, Immolate, Curse of Agony, Curse of Doom, Unstable Affliction, Siphon Life)",
            "Removed Sunfire (not in TBC)",
        },
    },
    {
        version = "2.6.6",
        features = {},
        fixes = { "Added Vampiric Touch to Priest Multi-DoT tracking" },
    },
    {
        version = "2.6.5",
        features = {},
        fixes = { "Added all ranks of Shadow Word: Pain and Devouring Plague for Priest Multi-DoT tracking" },
    },
    {
        version = "2.6.4",
        features = {},
        fixes = { "Fixed proc tracker icons showing as grey boxes (draw layer issue)" },
    },
    {
        version = "2.6.3",
        features = {},
        fixes = { "Proc tracker duration now updates smoothly every 0.1s instead of only on buff changes" },
    },
    {
        version = "2.6.2",
        features = {},
        fixes = { "Fixed CurseForge changelog display" },
    },
    {
        version = "2.6.1",
        features = { "Added Ice Barrier to Mage default cooldowns" },
        fixes = {},
    },
    {
        version = "2.6.0",
        features = {
            "Added default cooldown tracking for Druid, Shaman, Hunter, Rogue, and Warrior",
            "All 9 classes now have default cooldowns configured",
        },
        fixes = {},
    },
    {
        version = "2.5.1",
        features = {},
        fixes = {
            "Added Ice Block to Mage default cooldowns",
            "Fixed upgrade migration so existing users get new default cooldowns",
        },
    },
    {
        version = "2.5.0",
        features = {
            "Added default cooldown tracking for Mage, Priest, Warlock, and Paladin",
            "Cooldown tracker now automatically shows class-relevant abilities (Cold Snap, Icy Veins, etc.)",
        },
        fixes = {},
    },
    {
        version = "2.4.2",
        features = {},
        fixes = {},
        changes = { "Profiles section now shows \"Coming Soon\" (not yet implemented)" },
    },
    {
        version = "2.4.1",
        features = {},
        fixes = { "Updated Interface version for TBC Anniversary (2.5.5)" },
    },
    {
        version = "2.4.0",
        features = {},
        fixes = {},
        changes = {
            "Removed duplicate \"Enabled\" checkboxes from individual module settings",
            "Module enable/disable toggles now only on General screen to avoid confusion",
        },
    },
    {
        version = "2.3.1",
        features = {},
        fixes = { "Fixed CurseForge showing incorrect version number" },
    },
    {
        version = "2.3.0",
        features = {
            "Player castbar now uses class colours by default",
            "Added \"Look & Feel\" section in options with class colours toggle",
            "Added divider in options menu to separate module settings from appearance/profiles",
        },
        fixes = {},
    },
    {
        version = "2.2.0",
        features = { "Added option to hide default Blizzard cast bar (under Player Castbar settings)" },
        fixes = {},
    },
    {
        version = "2.1.0",
        features = {},
        fixes = {
            "Adjusted default positions for target-of-target and focus castbars to avoid overlap with action bars",
            "Fixed release zip containing lowercase folder name causing addon to fail to load",
        },
    },
    {
        version = "2.0.0",
        features = {
            "Player, target, focus, and target-of-target castbars",
            "GCD indicator",
            "Five Second Rule tracker",
            "Swing timers (mainhand, offhand, ranged)",
            "DoT tracker",
            "Multi-DoT tracker",
            "Cooldown tracker",
            "Proc tracker",
            "Interrupt tracker",
        },
        fixes = {
            "Fixed combat log API for TBC Anniversary (use CombatLogGetCurrentEventInfo)",
            "Fixed options panel sliders not displaying",
            "Multi-DoT tracker now shows with 1+ targets (was 2+)",
            "Multi-DoT tracker hides current target (only shows other targets)",
            "Multi-DoT bar no longer overflows container",
            "Multi-DoT layout: icons first, then mob name",
            "Multi-DoT name positioning is now dynamic based on number of dots",
            "Added Frostbolt slow to tracked spells for Mage",
            "Added C_Timer.After fallback for addon initialization",
        },
    },
}

-- Export changelog for use by Options panel
function WhatsNew:GetChangelog()
    return changelog
end

--------------------------------------------------------------------------------
-- Version Comparison
--------------------------------------------------------------------------------

function WhatsNew:ShouldShow()
    local currentVersion = Castborn.version
    local lastSeen = CastbornDB.lastSeenVersion

    -- Show if no last seen version (new install or first update with this feature)
    -- Or if current version is different from last seen
    return lastSeen == nil or lastSeen ~= currentVersion
end

function WhatsNew:MarkAsSeen()
    CastbornDB.lastSeenVersion = Castborn.version
end

--------------------------------------------------------------------------------
-- UI Creation (Gilded Grimoire: Systems/Theme.lua)
--------------------------------------------------------------------------------

local Theme = Castborn.Theme

local function CreateWhatsNewFrame()
    local frame = Theme:CreatePanel({
        name = "CastbornWhatsNewFrame",
        width = 480,
        height = 460,
        title = "What's New",
        titleSize = 28,
    })
    frame:SetPoint("CENTER", UIParent, "CENTER", 0, 40)
    frame:SetFrameLevel(200)
    local inner = frame.inner

    frame.subtitle = inner:CreateFontString(nil, "OVERLAY")
    Theme:Font(frame.subtitle, "subtitle", 15)
    frame.subtitle:SetPoint("TOP", frame.rule, "BOTTOM", 0, -6)

    -- Scrolling list of versions
    local scrollFrame = CreateFrame("ScrollFrame", nil, inner, "UIPanelScrollFrameTemplate")
    Theme:SkinScrollBar(scrollFrame)
    scrollFrame:SetPoint("TOPLEFT", 24, -92)
    scrollFrame:SetPoint("BOTTOMRIGHT", -34, 58)

    local scrollChild = CreateFrame("Frame", nil, scrollFrame)
    scrollChild:SetSize(410, 1) -- height set when the list is drawn
    scrollFrame:SetScrollChild(scrollChild)
    frame.scrollFrame = scrollFrame
    frame.scrollChild = scrollChild

    -- A quiet rule above the button
    local rule = inner:CreateTexture(nil, "ARTWORK")
    rule:SetHeight(1)
    rule:SetPoint("BOTTOMLEFT", 20, 50)
    rule:SetPoint("BOTTOMRIGHT", -20, 50)
    rule:SetColorTexture(Theme:Color("divider"))

    frame.gotItBtn = Theme:CreateButton(inner, "Got it", 120, function()
        WhatsNew:Hide()
    end, "primary")
    frame.gotItBtn:SetHeight(26)
    frame.gotItBtn:SetPoint("BOTTOM", 0, 14)

    -- Dim overlay behind the frame
    frame.overlay = CreateFrame("Frame", "CastbornWhatsNewOverlay", UIParent)
    frame.overlay:SetFrameStrata("FULLSCREEN_DIALOG")
    frame.overlay:SetFrameLevel(199)
    frame.overlay:SetAllPoints(UIParent)
    frame.overlay:EnableMouse(true) -- Block clicks to things behind

    frame.overlay.bg = frame.overlay:CreateTexture(nil, "BACKGROUND")
    frame.overlay.bg:SetAllPoints()
    frame.overlay.bg:SetColorTexture(0, 0, 0, 0.7)

    frame.overlay:Hide()
    return frame
end

-- Widget: Animated cooldown reorder demo
local function CreateCooldownReorderDemo(parent, yOffset)
    local demoFrame = CreateFrame("Frame", nil, parent)
    demoFrame:SetSize(140, 44)
    demoFrame:SetPoint("TOPLEFT", 16, yOffset)

    local iconSize = 36
    local spacing = 6
    local iconTextures = {
        "Interface\\Icons\\Spell_Frost_FrostShock",
        "Interface\\Icons\\Spell_Fire_FlameBolt",
        "Interface\\Icons\\Spell_Nature_Lightning",
    }

    local icons = {}
    for i = 1, 3 do
        local icon = CreateFrame("Frame", nil, demoFrame)
        icon:SetSize(iconSize, iconSize)
        icon:SetPoint("LEFT", (i - 1) * (iconSize + spacing), 0)

        icon.tex = icon:CreateTexture(nil, "ARTWORK")
        icon.tex:SetAllPoints()
        icon.tex:SetTexture(iconTextures[i])
        icon.tex:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        icon.border = icon:CreateTexture(nil, "BORDER")
        icon.border:SetPoint("TOPLEFT", -1, 1)
        icon.border:SetPoint("BOTTOMRIGHT", 1, -1)
        icon.border:SetColorTexture(Theme:Color("rule"))

        -- Store home positions (offsets from left)
        icon.homeX = (i - 1) * (iconSize + spacing)
        icons[i] = icon
    end

    -- Animation state
    local animElapsed = 0
    local animPhase = "pause"  -- "animate" or "pause"
    local animDuration = 0.5
    local pauseDuration = 2.5

    -- Target positions during animation: icon 3 -> slot 1, icons 1,2 -> shift right
    local function UpdateAnimation(elapsed)
        animElapsed = animElapsed + elapsed

        if animPhase == "pause" then
            if animElapsed >= pauseDuration then
                animElapsed = 0
                animPhase = "animate"
            end
        elseif animPhase == "animate" then
            local t = math.min(animElapsed / animDuration, 1)
            -- Ease in-out
            t = t * t * (3 - 2 * t)

            local step = iconSize + spacing
            -- Icon 3 moves from slot 3 to slot 1
            icons[3]:ClearAllPoints()
            icons[3]:SetPoint("LEFT", 2 * step - 2 * step * t, 0)

            -- Icon 1 moves from slot 1 to slot 2
            icons[1]:ClearAllPoints()
            icons[1]:SetPoint("LEFT", step * t, 0)

            -- Icon 2 moves from slot 2 to slot 3
            icons[2]:ClearAllPoints()
            icons[2]:SetPoint("LEFT", step + step * t, 0)

            if animElapsed >= animDuration then
                animElapsed = 0
                animPhase = "reset"
            end
        elseif animPhase == "reset" then
            if animElapsed >= 1.0 then
                -- Reset to original positions
                for i = 1, 3 do
                    icons[i]:ClearAllPoints()
                    icons[i]:SetPoint("LEFT", icons[i].homeX, 0)
                end
                animElapsed = 0
                animPhase = "pause"
            end
        end
    end

    demoFrame:SetScript("OnUpdate", function(self, elapsed)
        UpdateAnimation(elapsed)
    end)

    return demoFrame, 52  -- frame and height consumed
end

local widgetBuilders = {
    cooldown_reorder_demo = CreateCooldownReorderDemo,
}

-- Sections of a changelog entry, in the order they are listed
local SECTIONS = {
    { key = "features", label = "NEW" },
    { key = "changes", label = "CHANGED" },
    { key = "fixes", label = "FIXED" },
}

-- Draw the version history into `parent` (a scroll child) at `width` pixels wide. Each call
-- replaces what an earlier call drew. Returns the height used.
function WhatsNew:RenderChangelog(parent, width)
    if parent.changelogContent then
        parent.changelogContent:Hide()
    end
    local content = CreateFrame("Frame", nil, parent)
    content:SetPoint("TOPLEFT", 0, 0)
    content:SetWidth(width)
    parent.changelogContent = content

    local y = 0
    for i, entry in ipairs(changelog) do
        if i > 1 then
            local divider = content:CreateTexture(nil, "ARTWORK")
            divider:SetHeight(1)
            divider:SetPoint("TOPLEFT", 0, y)
            divider:SetPoint("TOPRIGHT", 0, y)
            divider:SetColorTexture(Theme:Color("divider"))
            y = y - 14
        end

        -- Version: serif, gold for the current release
        local version = content:CreateFontString(nil, "OVERLAY")
        Theme:Font(version, "heading", 20)
        version:SetPoint("TOPLEFT", 0, y)
        version:SetText("v" .. entry.version)
        if i > 1 then version:SetTextColor(Theme:Color("muted")) end

        if i == 1 then
            local tag = CreateFrame("Frame", nil, content)
            Theme:Chamfer(tag, { cut = 4, fill = "ribbonA", edge = "accent" })
            local tagText = tag:CreateFontString(nil, "OVERLAY")
            Theme:Font(tagText, "strong", 10)
            tagText:SetTextColor(Theme:Color("onAccent"))
            tagText:SetPoint("CENTER", 0, 0)
            tagText:SetText("CURRENT")
            tag:SetSize(tagText:GetStringWidth() + 14, 16)
            tag:SetPoint("LEFT", version, "RIGHT", 10, 0)
        end
        y = y - 28

        for _, section in ipairs(SECTIONS) do
            local items = entry[section.key]
            if items and #items > 0 then
                local label = content:CreateFontString(nil, "OVERLAY")
                Theme:Font(label, "strong", 11)
                label:SetTextColor(Theme:Color("accent"))
                label:SetPoint("TOPLEFT", 2, y)
                label:SetText(section.label)
                y = y - 17

                for _, item in ipairs(items) do
                    local marker = content:CreateTexture(nil, "ARTWORK")
                    marker:SetTexture(Theme.media.diamond)
                    marker:SetVertexColor(Theme:Color("rule"))
                    marker:SetSize(7, 7)
                    marker:SetPoint("TOPLEFT", 6, y - 5)

                    local text = content:CreateFontString(nil, "OVERLAY")
                    Theme:Font(text, "body", 14)
                    text:SetPoint("TOPLEFT", 20, y)
                    text:SetWidth(width - 24)
                    text:SetJustifyH("LEFT")
                    text:SetSpacing(2)
                    text:SetText(item)
                    if i > 1 then text:SetTextColor(Theme:Color("navText")) end
                    y = y - text:GetStringHeight() - 6
                end
                y = y - 4
            end

            -- The animated demo sits under the features
            if section.key == "features" and entry.widget and widgetBuilders[entry.widget] then
                local _, widgetHeight = widgetBuilders[entry.widget](content, y)
                y = y - widgetHeight - 4
            end
        end

        y = y - 8
    end

    local height = math.abs(y)
    content:SetHeight(height)
    return height
end

--------------------------------------------------------------------------------
-- Public API
--------------------------------------------------------------------------------

function WhatsNew:Show()
    if not whatsNewFrame then
        whatsNewFrame = CreateWhatsNewFrame()
    end

    whatsNewFrame.subtitle:SetText("Castborn v" .. Castborn.version)

    local scrollChild = whatsNewFrame.scrollChild
    scrollChild:SetHeight(self:RenderChangelog(scrollChild, scrollChild:GetWidth()) + 10)
    whatsNewFrame.scrollFrame:SetVerticalScroll(0)

    whatsNewFrame.overlay:Show()
    whatsNewFrame:Show()
end

function WhatsNew:Hide()
    if whatsNewFrame then
        whatsNewFrame:Hide()
        whatsNewFrame.overlay:Hide()
    end

    -- Mark as seen when dismissed
    self:MarkAsSeen()
end

function WhatsNew:IsShown()
    return whatsNewFrame and whatsNewFrame:IsShown()
end

Castborn:RegisterModule("WhatsNew", WhatsNew)
