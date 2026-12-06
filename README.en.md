# Night Coop · Egg Rush

[简体中文](README.md)

A pixel-art browser collection game with **4 maps × 4 rooms = 16 stages**. Collect as much as possible in each 60-second room and spend earned coins on upgrades. The current playtest exposes all 16 rooms immediately.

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
