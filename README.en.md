# Night Coop · Egg Rush

[简体中文](README.md)

A pixel-art browser collection game with **4 maps × 4 rooms = 16 stages**. Collect as much as possible in each 60-second room and spend earned coins on upgrades. The current playtest exposes all 16 rooms immediately.

## Assessment entry and quick start

For desktop players who enjoy short pixel-art gathering, route choices and evasion. Move to collect within the timer, use cover against patrol sight, evade the farmer when alert rises, then spend the round's earnings on upgrades. The night-farm theme combines visible cones, collection chains, hidden snake eggs and map-local upgrades.

- **Submission URL** — [shared sd5913 repository](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens). Submit this repository URL through the Canvas group assignment by 6 December 2026, 23:59 Hong Kong time.
- **Browser demo** — [play online](https://night-coop-play-7k2.limberpetunia4.chatgpt.site) with a desktop keyboard and mouse. Deployment is separate from merging source; record the actual build/deployment version when testing.
- **Local run** — Install **Godot 4.5.1 Standard**, download the repository, import its root `project.godot`, then press F5. Source execution needs no export templates, API keys, .NET or additional plugins.
- **Controls** — WASD/arrows move; ordinary ground resources are absorbed within reach; left-click gold, snake eggs and resource stations; touch powerups; Esc pauses or navigates back. All sixteen stages are currently open for playtesting.
- **Platforms and limits** — Desktop browsers and native Godot are the primary targets. Serve Web exports over HTTP(S); touch controls are not implemented. Saves stay in the current browser/device. Packaging requires matching 4.5.1 export templates.
- **Review evidence** — [shared development plan](DEVELOPMENT_PLAN.md), this README's progress/contribution records, [credits and AI use](CREDITS.md), [delivery checklist](DELIVERY_REVIEW.md), and [build runs](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/actions). The plan includes historical rules; current controls are documented here.

- **Automatic gathering:** ordinary ground eggs, wool, pinecones and cabbages are absorbed when they enter the player’s pickup ring, subject to cover. Gold items, hidden snake eggs and resource stations still require left-clicks. Clicking a reachable ground item retains whole-ring collection of unblocked items; stations yield one item per click. Target selection allows 24 design-screen pixels around an eligible ground item. WASD/arrows move; Esc pauses. Chains, flying harvest effects and pickup sounds remain active. Four maps have separate looping music tracks and gameplay, danger, powerup, interface and settlement sounds.
- **Fair starts and patrols:** the first three seconds protect the player from hen sight, clucks, alert gains and capture. Hens start in all four quadrants and repeatedly shuffle global destinations, with navigation around cover and recovery from blocked routes.
- **Continuous supply:** ground eggs respawn in random batches. Nests show their actual 2–6 egg stock and refill after being emptied.
- **Chains:** collect within 2.2 seconds to keep a chain. Every 12 pickups increases the multiplier, up to four times. A broken chain never deducts earned points. Timeout settles the run, without a fixed target or exit requirement.
- **Four themed maps:** chickens/eggs, sheep/wool, squirrels/pinecones and dogs/cabbages. Finish four rooms to unlock the next map. All themes share spawning, collection and sight-cone patrol rules. Each room is a finite large map generated at startup. A smooth camera follows the player at a fixed 1x zoom, showing only part of the world.
- **Golden rewards:** maps other than Squirrel Yard introduce a golden animal halfway through rooms 3–4, with another at three-quarters of room 4. Squirrel Yard has no golden squirrels; golden pinecones appear in random ground batches. Golden resources have a base value of five points instead of one.
- **Permanent wallet, map-local buffs:** five points earn one coin. Coins survive changing maps, restarting maps and reloading. Gather radius, bonus yield and nest refill accumulate across a map’s four rooms; entering another map or restarting resets only buffs and that run. The menu allows buying buffs for the selected map before starting. One Start click plays its transition and launches the room directly.
- **Progress and transitions:** room records, map totals and unlocks are saved in this browser. Walking transitions take about one second, or 1.8 seconds in snake rooms, and consume no round time. Unsettled rooms restart after leaving. Legacy saves retain coins, buffs and the original first-map progress. Saves do not sync across devices.

[Play in your browser](https://night-coop-play-7k2.limberpetunia4.chatgpt.site)

## Run and check

The UI now uses a map sidebar, room buttons, upgrade cards and a three-part harvest settlement. A segmented alert meter, urgent final-ten-second timer, compact actor-side buff meters and a dedicated pause card share the navy/gold pixel style. Score uses a star icon; currency uses coins. See [UI_DESIGN.md](UI_DESIGN.md). Native Chinese/English captures and the four themed maps have been inspected; browser acceptance testing remains pending. In-round notices use a compact 440×36 panel with a 55%-opaque background and readable outlined text.

Use **Godot 4.5.1 Standard** with matching export templates, Compatibility rendering and a 960×540 design viewport. Desktop startup is maximized. Import `project.godot` and press F5. The entry scene is `scenes/arcade/game.tscn`; the original stealth scene remains at `game.tscn` for reference.

```bash
godot --headless --path . --import
godot --headless --path . --fixed-fps 60 --script tests/arcade_flow.gd
godot --headless --path . --fixed-fps 60 --script tests/arcade_roaming.gd
godot --headless --path . --fixed-fps 60 --script tests/map_progression.gd
godot --headless --path . --fixed-fps 60 --script tests/snake_playtest.gd
godot --headless --path . --fixed-fps 60 --script tests/patrol_recovery.gd
godot --headless --path . --fixed-fps 60 --script tests/powerups.gd
godot --headless --path . --export-release Web build/web/index.html
```

Serve Web exports over HTTP(S). Keep build output out of Git. `.codex/setup.sh` installs matching editor/templates for the cloud environment. Generated character/environment art follows the supplied references; font licenses are in `assets/fonts/`.

Hens retain the original occluded sight cones and obstacle-aware patrols, now at speed 82. Being seen raises alert; at 100 the farmer arrives from the north. Capture settles the current score early without unlocking the next stage. Base pickup radius is 70 world units, plus 4 per gather upgrade.

Populations scale with playable area and chapter pressure. Chicken room 1-1 starts with 11 hens; room-one populations range from 11 to 13 across the four themes. See the density settings below. The halved pickup diameter uses a soft, hollow pale-yellow halo instead of dashes. Reachable hovered targets highlight; up/down movement uses four-frame front/back runs, including during pickups. The final ten seconds receive a visual cue. In eligible maps, golden animals arrive at 30 seconds in rooms 3–4, with a second at 45 seconds in room 4.

Combo feedback follows the player rather than occupying the top HUD. Every fifth pickup triggers a short scaling pop, golden sparks and encouragement. Powerups unlock at 1-2 (Double Badge: 2x score for 6s), 2-1 (Big Basket: +35% pickup radius for 6s), and 3-1 (Stealth Shield: unseen for 4s, without snake damage immunity). Earlier types remain available in later maps. Each eligible room starts with all 3–4 powerups scattered at least 160 screen pixels apart; there are no adjacent pairs or delayed spawn waves. Touch a powerup to activate it automatically; ordinary ground resources are absorbed within reach, while gold items, hidden snake eggs and resource stations retain their click rules. First contact pauses for an illustrated explanation; acknowledgement activates the full duration and is saved. Timers follow the player. See [ITEM_DESIGN.md](ITEM_DESIGN.md) and `tests/powerups.gd`. These features are present in the shared source. Browser acceptance testing remains pending.

Snake eggs are implemented in chicken rooms 2–4. See [GAME_FRAMEWORK.md](GAME_FRAMEWORK.md) and [VISUAL_PLAN.md](VISUAL_PLAN.md).

Chicken room one has no snakes; rooms two, three and four randomly hide exactly 2, 3 and 4 snake eggs among their initial ground eggs. Only click collection triggers them; there is no timed encounter schedule. A warning transition precedes those rooms. After a 1.5s pickup/enlarge/crack/hatch sequence and a frightened-player exclamation, snakes dash in one fixed direction, stop at cover/walls, and never home toward the player. Contact costs at most three score points, breaks the chain and grants 1.2s protection without ending the run or deducting coins.

New animal and resource art shares a pixel-grid shader with hard alpha and color steps. Garden stations use woven vegetable baskets; ground cabbages still sprout with soil particles. Growth is visual and never blocks collection. Net-displacement recovery fixes ordinary and golden animals jittering at crate corners.

`ArcadeGame.free_stage_select` defaults to true for testing. Set it to false for the original sequential progression. Map entry still resets buffs and keeps coins; picking another room within the same map keeps buffs. Additional regressions: `tests/snake_playtest.gd` and `tests/patrol_recovery.gd`.

Refinement: detection triggers a brief screen shake and large local exclamation, with a cooldown. Difficulty rises within each chapter; the next chapter opens above the previous opener and below its finale. Later patrols see farther and build alert faster. Animals no longer feed live positions to an active farmer. Farmer chase speed is 185–222.5 versus player speed 330. Every room requires alert 100. After reaching the reported search area or first seeing the player, three continuous seconds without sight ends pursuit; a leaving farmer cannot reacquire the player and a six-second departure grace prevents immediate replacement. Squirrel maps replace golden squirrels with randomly spawned golden pinecones. Sheep maps add hay and fences, squirrel maps pines and bushes, and gardens hedges and nursery borders. Shared collision footprints remain unchanged. Verify with `tests/harvest_refinement.gd`.

Regression `tests/collection_escape.gd` covers whole-ring pickup, reach/cover, one-click cross-map/replay starts, pre-start buying, alert 100, slower pursuit and a real three-second escape with pause/departure grace.

Patrol sight tuning narrows animal cones from 78° to approximately 54–60°. The former full-map camera displayed sight ranges of about 140–159 design pixels. With the current fixed 1x follow camera, range follows `(140 + pressure * 5) * room_scale`, approximately 140–254 world units. The drawn cone and actual visibility test use the same settings. Cover, alert 100 and farmer escape rules remain active.

## Shared progress and playtest log

The shared log in [README.md](README.md) records the teacher's reviewed baseline (`1fa4359`), merged PRs #4/#5, known engineering evidence, next actions and owner placeholders. The historical storage-notice update was based on `c1306ea`. Browser persistence, normal unlocks, blocked storage/private-window behavior, new-player comprehension and late-room readability are explicitly **pending**, with no invented results. That historical storage update performed build preparation only. The newer native checks and scripted playthroughs are recorded below; browser acceptance remains pending.

Startup now distinguishes a missing save from denied reads and failed writes. A unique temporary key checks writability without touching the progress key. Unreadable or unrecognized saves stay protected from overwrite while the player continues temporarily. Menu and in-round notices explain the possible loss of temporary/new progress on refresh or close; a later successful write clears a write-failure notice. Private browsing does not automatically imply blocked storage. Record the exact commit, browser/version and window size when these cases are eventually tested.


## Audio integration

Gameplay audio checks cover 49 cue entries, four looping map tracks, batched pickups, gold rewards, multiplier changes, powerup activation/refresh/expiry, danger, pause/resume and settlement. Run `godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/audio_integration.gd`. Dummy-driver checks verify event logic; audible playback and browser listening tests remain pending. Local Web export is blocked by missing Godot 4.5.1 Web templates.

Choose each map to check music and harvest cues, touch each powerup to check its first-contact pause and timers, and trigger the farmer and snake to check warning, escape and outcome sounds.

### Animal approach cues

Quiet chicken, sheep, squirrel and dog calls warn when an animal's sight-cone edge is approaching the player from outside the cone, within 42 design-screen pixels. Closer edges produce louder cues. Cover, opening protection, stealth, pause and existing danger alarms suppress these calls. Global spacing is at least 2.4 seconds and each animal waits at least 5 seconds between calls. Actual detection uses the louder alarm. This changes audio feedback only. Run `tests/animal_approach_audio.gd` with the same headless command pattern.

## Title screen

Startup shows the illustrated farm title. Click Start or press Enter to open map/room selection; this does not begin the room timer. The language button switches Chinese and English. Pause, results and abandoned runs return to the selection flow without replaying the title. Verify with `godot --headless --path . --script tests/title_screen.gd`.

## Large maps and camera

All four themes use the following room sizes.

| Room | World size | Covers | Resource stations | Initial ground items | Animals across themes |
| --- | --- | ---: | ---: | ---: | --- |
| 1 | 1920×1080 | 14 | 12 | 96 | 11–13 |
| 2 | 2304×1296 | 21 | 18 | 139 | 17–20 |
| 3 | 2688×1512 | 28 | 24 | 189 | 25–28 |
| 4 | 3072×1728 | 36 | 31 | 246 | 34–39 |

The finite world is generated once at room startup. Camera2D uses `zoom = (1,1)`, smoothing speed `6`, smooth limits and boundaries matching the full background. Starting or rebuilding a room resets smoothing at the player. Shake offsets are also clamped within the map. The design UI remains 960×540. Existing collection, enemies, powerups, upgrades, settlement and persistence continue to operate. Run `tests/camera_follow.gd` to verify all 16 stages, camera reuse, fixed zoom, smooth follow and corner limits including shake.

### Content density and safe routes

Relative to the original 888×404 playable area, room area factors are 4, 5.76, 7.84 and 10.24. Covers use `ceil(3.5 * area_factor)`, stations use `ceil(3 * area_factor)`, initial ground stock uses `ceil(24 * area_factor)` and the ground cap uses `ceil(40 * area_factor)`. Animal counts also account for room and map difficulty. Timed ground replenishment increases its batch size with area.

Each content type independently tours shuffled cells of approximately 320×260 world units. Minimum center spacing is 220 for covers, 180 for stations and 140 for initial animals; ground batches maintain at least 40 between items. Placement attempts are bounded. Cover centers stay at least 200 from player spawn. Initial animals stay at least the room's sight range plus 100 from spawn. Covers remain separated from other covers and the arena boundary, leaving traversable passages. The current collision shapes are used to bake navigation for the generated layout.

Ground tiles repeat at 128×96, and fixed-size edge decorations repeat along the perimeter. `tests/world_density.gd` checks populations, regional distribution, spawn safety and navigation across all 16 stages with three seeds, totaling 48 generated worlds. It checks access to resource stations, ground resources, animals, powerups and the four main regions.

## Screen coordinates and farmer direction

World positions are transformed through the current camera into viewport and UI coordinates. Actor-side chains, protection labels and powerup timers refresh after the camera update. Special-item and station clicks use the current world canvas inverse transform. Ordinary ground collection retains radius and occlusion checks. Flying harvest effects are drawn in world space. Score, time and pause controls remain fixed, and compact translucent notices retain their styling.

An edge arrow points toward an offscreen farmer who has entered the map and is still active. It hides when the farmer enters the viewport, leaves, or the game displays pause, teaching or settlement screens. A farmer approaching from the north first travels toward the original reported location. Once within the search area or after seeing the player, the existing three-second sight-loss rule applies. This prevents premature departure before arriving. Speeds, alert threshold, capture distance and departure rules retain their existing settings.

### Scripted pacing results

On 5 December 2026, Godot 4.5.1 and fixed seed 7 were used for six scripted playthroughs. The controller supplied movement input along navigation paths to gather ordinary ground items. Tutorials were already acknowledged; it did not deliberately click special items or use the Space timing challenge.

| Map and room | Elapsed seconds | Items collected | Regions visited | Outcome |
| --- | ---: | ---: | ---: | --- |
| Coop 1-1 | 57.1 | 428 | 4 | Caught |
| Sheepfold 2-1 | 60.0 | 462 | 4 | Timeout settlement |
| Squirrel Yard 3-1 | 60.0 | 411 | 4 | Timeout settlement |
| Garden 4-1 | 60.0 | 488 | 4 | Timeout settlement |
| Coop 1-4 | 60.0 | 401 | 3 | Timeout settlement |
| Garden 4-4 | 38.7 | 321 | 4 | Caught |

All six runs sustained collection and crossed regions, with actual capture pressure in later play. This pass retains the 60-second duration, player speed 330 and current area densities. One automated route does not establish human difficulty. Native rendering was checked on all four themes after movement, including HUD placement, chains, translucent notices and the direction arrow.

Human playtests should record whether new players understand automatic gathering versus clicks, can interpret the farmer arrow and evade snake eggs, and find the pace comfortable. Audible playback, browser frame rates and browser persistence still require acceptance testing.

Additional checks use the usual `godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script PATH` command.

| Script | Coverage |
| --- | --- |
| `tests/auto_absorb.gd` | Four-theme automatic gathering, reach upgrades, cover, pause, special exclusions, chains and double rewards |
| `tests/screen_coordinates.gd` | Coordinate conversion, gold/snake/station clicks, camera update timing, fixed HUD, local feedback and arrow lifecycle |
| `tests/farmer_arrival.gd` | Actual navigation from the entrance in all four final rooms, arrival grace and three-second sight loss |
| `tests/pacing_playtest.gd` | Six scripted playthroughs and pacing metrics |

The latest local run passed all 18 test scripts. Some checks still report resources in use at shutdown. Web export still requires matching 4.5.1 templates; these results do not establish the status of the hosted browser demo.


## Final delivery review

See [delivery requirements, known issues and pending human playtests](DELIVERY_REVIEW.md). Intended audience: desktop players who enjoy short pixel-art collection and evasion rounds. Use a desktop browser or Godot 4.5.1 Standard; touch controls are not implemented. No API keys are required to play. Progress is stored locally on the current device/browser.

Game images were made by Liupai with GPT (ChatGPT image generation), then selected, revised over multiple iterations and integrated into the game. ChatGPT/Codex also assisted code development, diagnosis, testing and documentation. Music and sound-effect provenance remains to be supplied by the audio contributors. Font licenses are included in the repository.

[Credits and tool attribution](CREDITS.md)

## Menu presentation update — 6 December 2026

Liupai revised the menu following playtest feedback: map selection and room preparation are separate, with centered upgrade/help dialogs. Main panels use 87% of the previous layout size (dialogs 82%), over a moonlit farm illustration. Theme-colored miniature scenes include animals, companions, fences, flowers, stars and harvest items. Gentle sprite bobbing and hover highlights reuse existing assets without running patrol AI or loading GIFs.

The map menu now includes Return to title and a confirmed Quit action. Escape navigates back through menus and pauses during play. Native Quit closes the game window; Web Quit stops the world/audio and shows an end screen. Background buttons are disabled while a dialog is open; repeated upgrades stay in the dialog.

Import/export and menu interaction checks are automated; visual review in a real window remains separate. Download main, import project.godot with Godot 4.5.1 Standard and run the project. Website publication is independent of merging source changes.


## FAN Wenqing — contribution and workload record

FAN Wenqing uses the Git author name `Thermomento` in this repository. These entries reconstruct work from the current chat, two E:/Codes chats, the early concept discussion, Git history and retained local logs. Codex assisted implementation, diagnosis, testing and documentation. November entries describe the original stealth prototype; December entries describe incremental work on the team's existing four-map, sixteen-room game.

| Date | Version / commit | Platform and evidence | Problem / work undertaken | Status | Next action / owner |
| --- | --- | --- | --- | --- | --- |
| 2026-11-05 | Initial baseline, `0f200ed` | Concept discussion and repository history | Define the observe–search–alarm–hide–collect loop, scope the project and plan staged development using the existing Catch the Light starter | Concept and baseline established | FAN Wenqing |
| 2026-11-09 | `a1a72a7`; E:/Codes | Godot 4.5.1 and template/path diagnostics | Prepare the editor, existing three-platform presets and build environment; investigate template relocation | Early checks were blocked by missing templates or shutdown timeout; later prototype exports passed | FAN Wenqing; results refer to their recorded stage |
| 2026-11-09 | `a1a72a7`; stages 1–2 | Movement, collision, search and extraction checks | Build a visible coop, independent player, three crates and six nests; implement the historical 120-second/six-egg objective, held-E search, cancellation, extraction, single settlement and restart | First complete stealth prototype submitted | FAN Wenqing with Codex assistance |
| 2026-11-09 | `a1a72a7`; stages 3–5 | Patrol, sight/cover, alert and farmer checks | Add two configurable hens, visible cones, occlusion, search noise, cooldowns, alert decay, farmer arrival, navigation, last-seen search, retreat and capture protection through walls | Original stealth loop complete; its alert threshold was 60 | FAN Wenqing; subsequent arcade rules evolved separately |
| 2026-11-09 | `a1a72a7`; stages 6–8 | 192 stock/goal combinations; 96 layout seeds; retained local logs | Seeded fixed nest stocks, anti-reroll rules, feed pickup/throwing/claiming and return to patrol; constrained 56-pixel-grid generation with safe starts, reachability, up to 12 retries and fixed-layout fallback | Random rewards, bait and constrained layout implemented; final prototype also sampled 256 seeds | FAN Wenqing |
| 2026-11-09 | `a1a72a7`; stages 9–10 | Windows and Chrome exported builds completed by automated input; seed 2 extracted six eggs in 25 seconds; eight restarts; Linux export only | Original night presentation, placeholder visuals, six basic sound cues, HUD/start/pause/results; four window sizes; fix stale search progress after releasing E during pause | Full original flow and three-platform export passed; scripted runs were muted | FAN Wenqing; later pixel art/UI/music remain credited to teammates |
| 2026-11-09 | `92f8bb6`, `9a220ce`, `dfde567`, `80ab256` | Bilingual runtime checks, local links and historical exports | Language switching and retained language state; split Chinese/English READMEs; write PROJECT_GUIDE and handoff/modification guidance | Bilingual documentation integrated | FAN Wenqing |
| 2026-11-12–19 | `0a0f3c8`, `1fa4359`; E:/Codes sync history | Collaborator/PR records; local update to ad0f42f on 19 November and successful import | Set up shared collaboration, integrate teammates' PRs #1/#2, synchronize main while retaining local configuration | Integration complete; that later Web export lacked templates | FAN Wenqing; underlying teammate implementations retain their own attribution |
| 2026-12-03–04 | `4504eaf` → `fb1048e` → `48d01ad` | Current chat and local/remote SHA checks | Establish E:/repos copy and integrate teammates' title, audio and UI updates; inspect the gameplay/code structure | Baseline prepared for further development | FAN Wenqing |
| 2026-12-05 | `0b2bfbb`; controls and notices | Godot version check and automatic-gathering regression | Configure the godot command, maximize startup, absorb ordinary ground resources with cover/chain/audio/effect behavior, retain special clicks, shrink notices to 440×36 with 55% opacity | Integrated into main | FAN Wenqing; reuse existing collection/UI components |
| 2026-12-05 | `0b2bfbb`; maps and camera | All sixteen camera stages and native rendering | Expand room sizes to 1920×1080, 2304×1296, 2688×1512 and 3072×1728; fixed 1x camera, smoothing speed 6, map/ shake limits and camera reuse across rebuilds | Large finite maps and smooth follow verified | FAN Wenqing; preserve the 960×540 design UI |
| 2026-12-05 | `0b2bfbb`; density and navigation | 48 worlds from sixteen stages and three seeds | Area-based cover/station/ground/animal populations, shuffled placement cells, spacing, safe starts, repeated edge decoration, tiling and navigation baking | Population, distribution, safe-start and route checks passed | FAN Wenqing; human density/pacing review pending |
| 2026-12-05 | `0b2bfbb`; coordinates and farmer | Four-theme special clicks, HUD timing and actual farmer navigation | Correct world/viewport/UI and effect coordinates; post-camera local feedback; offscreen farmer arrow and cleanup; prevent departure before arriving at the reported area | Coordinate and arrival checks passed; retain three-second sight loss after arrival | FAN Wenqing |
| 2026-12-05 | `0b2bfbb`; validation | Eighteen test scripts; six scripted runs; four native theme captures | Add six tests and update four existing ones; record collection, travel, regions, detection and farmer time; retain 60 seconds, speed 330 and current density | Four timeouts; catches at 57.1/38.7 seconds; shutdown resource warnings; local Web templates missing | FAN Wenqing; human play/listening/browser acceptance pending |
| 2026-12-05 | `e41f939` | Bilingual numbers, six-run metrics, code fences and local links checked | Synchronize English gathering/audio/maps/density/indicator/validation content and correct outdated descriptions | Documentation pushed to main | FAN Wenqing |
| 2026-12-06 | This addition, based on `083aff6` | Pull latest main, inspect chats, Git and local logs | Append FAN Wenqing's historical contribution and measurable workload records | Recorded; actual hours unavailable | FAN Wenqing; add future human-playtest evidence |

### Measurable deliverables

| Scope | Recorded workload | Interpretation |
| --- | --- | --- |
| Planning | Ten staged implementation/acceptance tasks | Concept and task breakdown documented in the early chats |
| Original prototype | `a1a72a7`: 58 files, 3,580 additions and 82 deletions | Includes scenes, imports, placeholder resources, translations and docs; not a count of handwritten code |
| Early QA | 192 stock/goal combinations, 96 layout seeds, a later 256-seed sample, eight restarts, Windows/Web complete automated runs and Linux export | Samples can overlap and must not be summed; historical results refer to that prototype |
| Bilingual handoff | Language support, split READMEs, PROJECT_GUIDE and four subsequent documentation commits | `92f8bb6`, `9a220ce`, `dfde567`, `80ab256` |
| Collaboration | Starter baseline registration, collaborator setup, two teammate PR integrations and repeated local main updates | Merge work is recorded separately from teammates' feature authorship |
| December feature release | `0b2bfbb`: 26 files, 710 additions and 66 deletions | Includes implementation, six new tests, four updated tests, UID files and documentation |
| New QA | auto_absorb, camera_follow, world_density, screen_coordinates, farmer_arrival and pacing_playtest; 18 tests at that version, 48 generated worlds and six scripted runs | Automated evidence and native rendering; human acceptance remains pending |
| English sync | `e41f939`: two README files, 90 additions and 17 deletions | Matching map sizes, metrics and local links checked |

Commit statistics overlap in scope and are not personal productivity or hour estimates. Actual working hours were not recorded, so no estimated hours or contribution percentages are assigned.

Historical local evidence includes `E:/Codes/build/phase-eight/verify_layout.log`, `verify_seeded_round.log`, `E:/Codes/build/playtest/windows-play.log`, browser screenshots and export logs in that directory. The Windows log retains the six-egg, 25-second extraction result. These files are in Git-ignored build directories and are not uploaded as repository attachments. Public evidence consists of commits, source, current regression scripts and the recorded pacing table. Original placeholder presentation/basic cues and the later teammates' pixel images, UI skin and music/audio are credited separately through their existing records and CREDITS.
