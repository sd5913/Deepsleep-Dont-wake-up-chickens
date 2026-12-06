# Pocket Harvest · Night Coop

[简体中文](README.cn.md) · [Play in your browser](https://night-coop-play-7k2.limberpetunia4.chatgpt.site)

A single-player pixel-art collection game for desktop players who enjoy short rounds, route choices and evasion. Gather eggs, wool, pinecones and cabbages across four maps and 16 rooms. Each round lasts 60 seconds: collect, avoid animal sight and the farmer, then spend your earnings on upgrades.

The mechanics draw inspiration from *Vampire Survivors* and other survival horde games: short-run accumulation, proximity collection and combinations of buffs, adapted to a night farm with occluded sight, hidden snake eggs and farmer pursuit.

## Start playing

- [Play the browser version](https://night-coop-play-7k2.limberpetunia4.chatgpt.site) with a desktop keyboard and mouse. This free-selection version opens all four maps and 16 rooms.
- For local play, install **Godot 4.5.1 Standard**, import the root `project.godot` and press **F5**. Uses Compatibility rendering; no .NET, extra plugins or API keys. Entry scene: `scenes/arcade/game.tscn`. Root `game.tscn` retains the earlier stealth prototype.
- WASD / arrows move; ordinary ground items absorb within reach; left-click gold items, hidden snake eggs and resource stations; touch powerups to activate; Esc pauses or navigates back.
- Main targets are desktop browsers and native desktop play. Web needs WebAssembly / WebGL 2.0 over HTTP(S); touch controls are not implemented. Saves stay on the current browser/device, without cross-device synchronization. Clearing site data removes local progress.

## Gameplay and mechanics

- **Proximity gathering:** ordinary eggs, wool, pinecones and cabbages absorb inside the pickup circle, respecting cover. Gold items, snake eggs and stations retain clicks; clicking a valid ground item also gathers unobstructed items across the circle. Chains, collection audio and backpack flight effects remain active. Base reach is 70 world units, plus 4 per reach upgrade.
- **Opening and patrols:** the first three seconds protect the player from sight-triggered calls and alert. Animals start apart and roam through four regions rather than circling their spawn points.
- **Replenishment:** ground resources spawn in batches throughout play. Stations visibly hold 2–6 items and refill after harvesting. Resources fly into the backpack with immediate score feedback.
- **Chains:** another pickup within 2.2 seconds maintains the chain. Every 12 raises the multiplier, up to 4x. Losing a chain does not remove earned score. Feedback follows the player, with encouragement every fifth pickup. Timeout settles the run without a fixed item quota or extraction requirement.
- **Progressive powerups:** room 1-2 introduces Double Badge (2x score, 6s); map 2-1 adds Big Basket (+35% reach, 6s); map 3-1 adds Stealth Shield (unseen by animals/farmer, 4s, without snake immunity). Earlier types remain in later maps. Eligible rooms start with 3–4 scattered powerups, at least about 160 world units apart at 1x zoom. Touch activates them. First contact pauses for teaching; confirmation grants the full duration and saves acknowledgement. Timers follow the player.
- **Four themes:** collect eggs in the coop, wool in the sheepfold, pinecones in the squirrel yard and cabbages in the dog-patrolled garden. Four rooms per map. Sequential mode unlocks the next map after its fourth room; the current free-selection version exposes all rooms.
- **Golden rewards:** eligible chicken, sheep and dog stages retain golden-animal events at 30 seconds in rooms 3–4, with another at 45 seconds in room 4. Squirrel maps use randomly spawned gold pinecones instead of golden squirrels. Ordinary items are worth one base point; gold items five.
- **Coins and upgrades:** every five score points yield one coin. Coins survive replays, map changes and reopening. Reach, extra harvest and refill upgrades accumulate across four rooms in a map, resetting on a new map or replay. Upgrades can be bought before starting the selected map. Starting plays one transition, then enters the round; purchases do not start play.
- **Progress and presentation:** room records, map totals and unlocks are saved. The roughly one-second running transition does not consume round time. An unfinished room restarts when revisited. Earlier saves preserve coins, buffs and first-map progress. Navy/gold pixel menus and HUD distinguish score, items and coins, with a segmented alert meter, final-ten-second cue and a separate pause card.

### Animals, farmers and snake eggs

Animals retain occluded sight, obstacle-aware patrols and net-movement-based recovery from corners. Sight cones are about 54–60 degrees; range follows `(140 + pressure * 5) * room_scale`, about 140–254 world units. Detection produces a brief shake and exclamation, without repeating every frame during sustained sight.

At alert 100 a farmer enters from the north. Player speed is 330 versus farmer speed 185–222.5. The farmer first travels toward the reported area; after reaching the search area or seeing the player, three continuous seconds without sight ends pursuit. Leaving farmers cannot capture, and a minimum six-second grace prevents immediate replacement. An edge arrow indicates an active offscreen farmer and hides during pause, teaching, settlement or departure. Capture settles earned score early without advancing the next room. Difficulty rises within a map; the next map opens above the previous opener but below its finale.

Coop room 1 has no snakes; rooms 2/3/4 start with 2/3/4 randomly hidden snake eggs, visually identical to ordinary eggs and triggered by clicks. A warning transition precedes these rooms. After a roughly 1.5-second lift/enlarge/crack/fright sequence, a snake dashes in one locked direction at speed 460, never homes, and disappears on cover/walls or timeout. Contact removes at most three score points, breaks the chain and grants 1.2s protection without taking coins or ending play. Movement remains available during the sequence.

Soft chicken, sheep, squirrel and dog calls warn when an animal's sight edge approaches within 42 units. Global cooldown is at least 2.4 seconds, per-animal cooldown five seconds. Cover, opening protection, stealth, pause and active danger alarms suppress these cues; actual detection retains the alarm sound.

### Maps, camera and interface

Each finite room is generated once at the start. Design UI remains 960×540 and desktop startup is maximized. Camera2D uses fixed `zoom=(1,1)`, smoothing speed 6, map limits and clamped shake. Spawn/room changes reset smoothing to avoid sliding from the previous position.

| Room | Map size | Area factor | Obstacles | Stations | Initial ground items |
| --- | --- | ---: | ---: | ---: | ---: |
| 1 | 1920×1080 | 4 | 14 | 12 | 96 |
| 2 | 2304×1296 | 5.76 | 21 | 18 | 139 |
| 3 | 2688×1512 | 7.84 | 28 | 24 | 189 |
| 4 | 3072×1728 | 10.24 | 36 | 31 | 246 |

Area factors use the original 888×404 playable area. Ground capacity is `ceil(40 × area factor)`; animal counts grow with area and pressure, about 11–39. Placement rotates through roughly 320×260 cells, with obstacle/station/animal center spacing of 220/180/140 and ground spacing 40. Obstacles stay 200 from spawn; animals stay at least sight range + 100 away. Floors tile at 128×96, borders use fixed decoration spacing, sampling has attempt limits, and navigation is rebaked.

Mouse picking uses camera-transformed world coordinates. Chains, protection and buff timers update after the camera; backpack effects remain in world space. Score, time and pause stay fixed on screen. Notices are 440×36 with a 55%-opaque background. Sheepfolds add hay, fences and troughs; squirrel yards pines/bushes; gardens hedges, nursery decoration and woven baskets. Cabbage growth particles are visual and do not delay collection.

Menus separate map selection and room preparation, with centered upgrade/help dialogs and disabled background buttons while open. Repeated upgrades stay in the dialog. Main panels are 87% of the earlier layout and dialogs 82%. Miniature themed farms reuse existing art for gentle animation/hover effects without patrol AI or GIFs. Back-to-title, staged Esc navigation and confirmed quit are available. Native quit closes the window; Web quit stops world/audio and shows an end screen.

### Saves

Coins, records, unlocks and teaching acknowledgements are local. Buffs persist between rooms on one map, reset on replay/map change, and never erase coins. Free selection does not directly change the map-unlock count; `ArcadeGame.free_stage_select=false` restores sequential progression.

Unreadable or unrecognized saves use temporary progress without overwriting the original. Write failures preserve in-memory progress and show a warning, updated after a later successful save. Browser privacy/storage policies can affect persistence.

## Shared progress and playtest log — updated 6 December 2026

Development, integration, feedback and checks in date order (Hong Kong time). The 9 November entries describe the original stealth prototype, which later evolved into the current timed collection game.

| Date | Contributor | Work and changes | Checks / feedback | Commits |
| --- | --- | --- | --- | --- |
| 2026-11-05 | FAN Wenqing | Proposed the night-farm stealth collection loop and staged the work around observation, searching, alarms, hiding and gathering, using the Catch the Light starter. | Concept discussion and repository setup. | [`0f200ed`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0f200ed) |
| 2026-11-09 | FAN Wenqing | Configured Godot 4.5.1, templates and three export targets; built the first coop prototype with movement/collision, three crates, six nests, a 120-second/six-egg objective, held-E search, extraction, pause and restart. | Movement, search, cancellation and settlement checks; resolved early template-path issues before the later exports. | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | Added two patrolling hens, visible occluded sight cones, noise, alert, farmer arrival, obstacle-aware pursuit, last-seen search and retreat. | Checked sight and capture through walls; the prototype used alert 60, whereas the current game uses 100. | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | Implemented seeded stock, anti-reroll rewards, feed bait and patrol recovery; added 56-pixel-grid layouts, safe starts, reachability checks, 12 retries and a fixed fallback. | Stage checks covered 192 stock/goal combinations and 96 layout seeds; a later sample covered 256 seeds. Samples may overlap. | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | Completed the initial placeholder night scene, six basic sound cues and HUD; fixed stale search progress after releasing E while paused. | Automated Windows/Chrome exported-build run: seed 2, six eggs and extraction in 25 seconds; eight restarts and four window sizes. Linux export checked; scripted runs were muted. | [`a1a72a7`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a1a72a7) |
| 2026-11-09 | FAN Wenqing | Added bilingual UI and retained language selection; split the READMEs and documented feature entry points, building and handoff. | Bilingual runtime, documentation links and contemporary three-platform export checks. | [`92f8bb6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/92f8bb6), [`9a220ce`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/9a220ce), [`dfde567`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/dfde567), [`80ab256`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/80ab256) |
| 2026-11-12 | Liu Pai / 刘派 | Improved hen movement, added a roaming hen, and integrated pixel characters, farm scenery and scaling adjustments. | Integrated through PR #1; movement and art iterations are retained in Git. | [`b0aa752`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/b0aa752), [`166a036`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/166a036), [`3483fa1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/3483fa1), [`494ea88`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/494ea88) |
| 2026-11-12 | Liu Pai / 刘派 | Shifted from extraction objectives toward timed scoring; iterated recoverable alert, bait, resource stations, four growing rooms and upgrades, restoring patrols and local click gathering. | Established the arcade direction, subsequently refined to 60-second rounds. | [`c2a3f03`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/c2a3f03), [`0ae7ad1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0ae7ad1), [`d03ecd6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/d03ecd6), [`9ded2c5`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/9ded2c5), [`9d617e4`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/9d617e4) |
| 2026-11-12 | FAN Wenqing | Organized shared-repository collaboration and integrated teammate PR #1. | Merge history; feature authorship remains with the original contributors. | [`0a0f3c8`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0a0f3c8) |
| 2026-11-13 | Liu Pai / 刘派 | Added opening grace, global roaming and more forgiving gathering; experimented with an early large-map follow camera. | The early large-map experiment was reverted the next day (0cf426b); the current camera was implemented in December. | [`a524eba`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/a524eba), [`8bc20c6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/8bc20c6) |
| 2026-11-13 | FAN Wenqing | Integrated teammate PR #2 and continued synchronizing shared main. | PR and local revision checks. | [`1fa4359`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/1fa4359) |
| 2026-11-14 | Liu Pai / 刘派 | Expanded to 16 rooms across coop, sheepfold, squirrel yard and garden; added persistent coins, snake eggs, free stage selection and themed presentation. | Four-map and snake-egg implementations entered the shared source. | [`175215d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/175215d), [`185f45f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/185f45f), [`33f0638`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/33f0638) |
| 2026-11-15 | Liu Pai / 刘派 | Refined whole-ring gathering, slower farmers, escaping pursuit and single-click round starts. | Merged in PR #4 on 16 November (2bfea84), with headless/native checks and CI export records. | [`92c3842`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/92c3842) |
| 2026-11-16 | Liu Pai / 刘派 | Reduced later-stage sight cones and kept displayed range aligned with actual detection. | PR #5 merged; CI exports and native sight comparisons recorded. | [`bbde8bd`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/bbde8bd), [`c1306ea`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/c1306ea) |
| 2026-11-16 | Liu Pai / 刘派 | Separated missing saves from read/write failures; added save-status messages and shared development records. | PR #6 merged; unreadable saves are protected from overwriting. | [`7440002`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/7440002), [`ad0f42f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/ad0f42f) |
| 2026-11-16 | Liu Pai / 刘派 | Iterated Double Badge, Big Basket and Stealth Shield in the browser version, with touch activation, first-use teaching and actor-side timers. | Website updated first; source synchronized on 19 November. | [`f85a7d5`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f85a7d5) |
| 2026-11-19 | Liu Pai / 刘派 | Synchronized progressive powerups, distributed placement and refreshed farm UI into the shared repository. | PR #7; Godot import, headless regression and Web export records. | [`f85a7d5`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f85a7d5), [`d98ac1f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/d98ac1f) |
| 2026-11-19 | Yan Yiming | Created six button-state textures, 13 map/room/function icons and a menu background; unified navy/gold styling and fixed text offsets and focus shading. | Godot 4.5.1 import, eight headless regressions and 960×540 Chinese/English native screenshot checks. | [`f8b184f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f8b184f) |
| 2026-11-19 | FAN Wenqing | Updated the original development checkout, checking the entry scene and local configuration. | Import passed; that Web export was blocked by missing matching templates. | [`ad0f42f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/ad0f42f) |
| 2026-11-24 | Liu Yiqun | Added four map music loops and sound effects for gathering, chains, powerups, danger, snakes and settlement. | Audio-specific headless checks; subsequently integrated in PR #10. | [`ebc4605`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/ebc4605) |
| 2026-11-26 | Liu Yiqun | Responded to feedback with soft calls for four animal types approaching the vision edge, using global and per-animal cooldowns. | Animal-approach audio checks. | [`0c87019`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0c87019) |
| 2026-11-26 | Liu Yiqun | Integrated a start screen and iterated the moonlit farm title presentation, leading into stage selection. | Native startup and UI checks; image-production attribution is recorded in Credits. | [`13165e6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/13165e6), [`6be5e0d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/6be5e0d) |
| 2026-11-26 | Yan Yiming | Narrowed the score panel and changed the alert bar/border to warm gold, with bright yellow above 80. | HUD script change committed. | [`4504eaf`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4504eaf) |
| 2026-11-26 | Giovanni Lion | Reviewed first-run UI and fixed alert localization; improved desktop archives and guarded Pages deployment configuration, correcting macOS lipo argument order. | Additional repository contribution; deployment configuration continued to evolve. | [`7b87785`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/7b87785), [`5da5c9f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5da5c9f), [`6e872c4`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/6e872c4) |
| 2026-12-03 | Yan Yiming | Added win/loss result pages, score/item/coin summaries and return navigation; normalized input serialization; added a full-screen title, language switch and quit entry. | Input semantics retained; title leads to selection and results return to the menu. | [`5d9724b`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5d9724b), [`63e28e9`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/63e28e9), [`fb1048e`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/fb1048e) |
| 2026-12-04 | Liu Yiqun / Liu Pai | Reconciled audio and title presentation with the main menu/results and merged PR #10. | Fixed-frame-rate headless checks covered startup, audio, cues, rounds and map progression. | [`62d4d32`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/62d4d32), [`48d01ad`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/48d01ad) |
| 2026-12-04 | FAN Wenqing | Established a new local checkout, integrated title/audio/UI updates and reviewed gameplay responsibilities in the code. | Checked local/remote revisions and established the baseline for the large-map work. | [`4504eaf`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4504eaf), [`fb1048e`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/fb1048e), [`48d01ad`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/48d01ad) |
| 2026-12-05 | FAN Wenqing | Configured the godot command and maximized startup; changed ordinary ground resources to proximity absorption while preserving cover, chains, audio and backpack effects; reduced notices to 440×36 at 55% opacity. | Automatic-gathering regression; special items retain click interaction. | [`0b2bfbb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0b2bfbb) |
| 2026-12-05 | FAN Wenqing | Expanded rooms with a fixed-1x smooth follow camera, map/shake limits, tiled floors, edge decoration and area-scaled resources, obstacles and animals. | 48 population/distribution/safe-start/navigation checks across 16 rooms and three seeds. | [`0b2bfbb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0b2bfbb) |
| 2026-12-05 | FAN Wenqing | Corrected world/viewport/UI coordinates and post-camera feedback; added an offscreen farmer arrow and prevented departure before reaching the reported area. | Added six tests and updated four; all 18 at that revision passed, with native checks on four themes and six scripted runs. | [`0b2bfbb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0b2bfbb) |
| 2026-12-05 | FAN Wenqing | Synchronized English mechanics, map/density/audio settings, coordinates, farmer indicators and the six-run log. | Checked key values and links in both languages. | [`e41f939`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/e41f939) |
| 2026-12-06 | Liu Pai / 刘派 | Addressed large-map stutter by skipping offscreen cone geometry and out-of-range cover corners; corrected compressed-music loop endpoints. | PR #11; native sampled work fell from about 6.19ms to 2.41ms, not a browser FPS measurement. | [`0868b4a`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/0868b4a), [`60b0b3f`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/60b0b3f) |
| 2026-12-06 | Liu Pai / 刘派 | Split map selection from preparation after feedback; centered upgrade/help dialogs, reduced panel sizes and added lightly animated farm scenery, back navigation, quit confirmation and a Web end screen. | PR #12 and menu interaction checks; main panels 87%, dialogs 82%, with no patrol AI in the scenery. | [`4dde63c`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4dde63c), [`8285d63`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/8285d63), [`f578a3d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f578a3d), [`3c1eabb`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/3c1eabb) |
| 2026-12-06 | Liu Pai / 刘派 | Clarified current mechanics and confirmed iterative GPT generation, selection and revision of the game images. | Credits and revision history. | [`376fb92`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/376fb92), [`5a9854d`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5a9854d) |
| 2026-12-06 | Yan Yiming | Updated shared progress and UI/flow contribution records. | README history. | [`5279fd1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/5279fd1), [`3bf7eb1`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/3bf7eb1), [`4ea7ea9`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/4ea7ea9), [`083aff6`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/083aff6) |
| 2026-12-06 | Liu Yiqun | Documented music, sound effects, animal-approach cues and title-screen contributions. | README history. | [`e006d66`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/e006d66) |
| 2026-12-06 | FAN Wenqing | Reconstructed workload from earlier development chats, prototype records and Git history; improved run/publishing instructions, then consolidated both timelines and contributor records. | Recorded traceable deliverables without estimating unrecorded hours. | [`514952e`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/514952e), [`f43b05a`](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/commit/f43b05a) |
| 2026-12-06 | FAN Wenqing | Confirmed Canvas submission and admin access for members, retaining the current game version for delivery; reported some stutter in local browser play. | Reported user feedback; existing GPT Site demo retained. | — |

## Contributions and workload

Recorded deliverables are used here because working hours were not logged; no hours or percentages are estimated. Commit diffs include assets, imports, tests and documentation. Earlier development chats help reconstruct the prototype work; commits, source and tests provide the public record.

### FAN Wenqing — contribution and workload record

Git author names: `Thermomento`.

| Scope | Work completed | Deliverables / record |
| --- | --- | --- |
| Concept and first prototype | Planned ten stages; movement, collisions, searching, alert, patrols, bait, farmers, randomized layouts, HUD and settlement. | a1a72a7: 58 files, +3,580/−82, including source, resources, imports and documentation. |
| Prototype checks and handoff | 192 stock/goal combinations, 96 layout seeds, a later 256-seed sample, eight restarts, four window sizes; automated Windows/Web completion and Linux export. | Bilingual UI, READMEs and feature handoff; test samples are not additive. |
| Shared repository integration | Collaborator setup, PR #1/#2 integration, repeated main synchronization and code/feature review. | 0a0f3c8, 1fa4359 and local development records. |
| Large maps and collection | Proximity absorption, maximized startup, compact translucent notices, four map sizes, smooth camera, density/navigation, coordinates and farmer indicators. | 0b2bfbb: 26 files, +710/−66, including tests and documentation. |
| Regression and bilingual records | Added six and updated four tests; 18 passed at that version, 48 generation checks and six scripted runs; synchronized English and consolidated contributor history. | e41f939, 514952e, f43b05a and this bilingual consolidation. |

### Liu Pai / 刘派 — contribution and workload record

Git author names: `pai liu / liupai-rachel / 刘派`.

| Scope | Work completed | Deliverables / record |
| --- | --- | --- |
| Core arcade gameplay | Expanded the stealth prototype into 60-second scoring, four maps/16 rooms, global patrols, coins/upgrades, whole-ring gathering, snake eggs and free selection. | PRs #1, #2, #4 and November iteration commits. |
| Interaction and saves | Refined sight, pursuit and escape; distinguished save failures; added three progressive powerups, distributed placement, teaching and timers. | PRs #5, #6, #7 and shared regressions. |
| Pixel art | Iteratively generated, selected and revised game images with GPT, integrating characters, animals, environments, resources and powerup themes. | 166a036, 3483fa1, 494ea88, 185f45f, 33f0638; source confirmed in 5a9854d. |
| Performance and menus | Culled offscreen cone work and distant cover, fixed compressed music loops, split map/preparation menus, and added centered dialogs, animated farms and quit navigation. | PRs #11/#12; added menu interaction checks, with native timing samples and export records. |

### Yan Yiming — contribution and workload record

Git author names: `YanYiming57`.

| Scope | Work completed | Deliverables / record |
| --- | --- | --- |
| Pixel UI components | Six button-state textures, 13 map/room/function icons and a menu background; unified navy/gold styling, 9-slice and focus treatment. | f8b184f; text alignment/focus fixes, eight regressions and bilingual captures. |
| HUD and results | Narrowed the score panel and introduced gold alert styling; implemented win/loss pages, score/items/coins and return navigation. | 4504eaf, 5d9724b. |
| Title, input and records | Full-screen title/background lettering, start/language/quit controls, input serialization cleanup, shared progress and contribution records. | 63e28e9, fb1048e, 5279fd1, 3bf7eb1, 4ea7ea9, 083aff6. |

### Liu Yiqun — contribution and workload record

Git author names: `LiuYiqun7 / LiuYiqun`.

| Scope | Work completed | Deliverables / record |
| --- | --- | --- |
| Music and sound effects | Four map music loops; gathering, multipliers, powerups, warnings, snakes, upgrades, settlement and UI cues. | ebc4605; four map tracks and audio-specific checks. |
| Animal approach cues | Soft calls for four animal types, a 42-unit edge test, 2.4-second global/five-second per-animal cooldowns and protection-state suppression. | 0c87019; animal_approach_audio checks. |
| Start screen and integration | Start-screen/moonlit farm presentation iterations; reconciled title, menu, settlement and audio conflicts during integration, and documented contributions. | 13165e6, 6be5e0d, 62d4d32, PR #10, e006d66. Image-production attribution follows Credits. |

### Giovanni Lion — contribution and workload record

Git author names: `Giovanni Lion`.

| Scope | Work completed | Deliverables / record |
| --- | --- | --- |
| Additional repository support | First-run UI review, alert-localization fix, desktop packaging/guarded Pages configuration and a macOS packaging-argument correction. | 7b87785, 5da5c9f, 6e872c4; recorded separately from the four team members' feature work. |

## Playtests and checks

On 5 December 2026, six scripted runs used Godot 4.5.1 and seed 7, providing movement input along navigation paths to collect ordinary items. Teaching was acknowledged; the controller did not deliberately click special items or use the Space challenge. These runs compared map coverage and collection pace; the 60-second duration, speed 330 and current densities were retained.

| Map / room | Seconds | Items | Regions visited | Outcome |
| --- | ---: | ---: | ---: | --- |
| Coop 1-1 | 57.1 | 428 | 4 | Caught |
| Sheepfold 2-1 | 60.0 | 462 | 4 | Timeout settlement |
| Squirrel Yard 3-1 | 60.0 | 411 | 4 | Timeout settlement |
| Garden 4-1 | 60.0 | 488 | 4 | Timeout settlement |
| Coop 1-4 | 60.0 | 401 | 3 | Timeout settlement |
| Garden 4-4 | 38.7 | 321 | 4 | Caught |

Native rendering was inspected on four themes. Local browser feedback on 6 December reported some stutter. The vision optimization's native sample fell from about 6.19ms to 2.41ms; this measures that sampled work, not browser FPS. Scripted routes are separate from human play feedback.

### Local checks and exports

`tests/` covers gameplay, absorption, progression, patrol recovery, snakes, powerups, audio, cameras, coordinates, navigation and menus. Run the other scripts in that directory in the same way:

```bash
godot --headless --path . --import
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/arcade_flow.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/auto_absorb.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/camera_follow.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/world_density.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/screen_coordinates.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/farmer_arrival.gd
godot --headless --audio-driver Dummy --path . --fixed-fps 60 --script tests/menu_navigation.gd
```

For exports, install matching **4.5.1** templates and create `build/web` first. Choose Web in Project → Export, or run:

```bash
godot --headless --path . --export-release Web build/web/index.html
python -m http.server 8000 --directory build/web
```

Open `http://localhost:8000`. In Linux cloud environments, `.codex/setup.sh` configures the editor/templates. Windows/Linux presets are also included. Build files and local logs stay outside Git. GitHub Actions [Check and export](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens/actions/workflows/build.yml) exports Web and desktop targets as the `game-exports` artifact; regression scripts run separately from export checks.

## Publishing and performance

Delivery uses the current 6 December 2026 main-line game version, with the GPT Site demo linked above. Source commits and website publication are separate operations.

| Option | How it fits |
| --- | --- |
| Current GPT Site | Existing playable link retained. |
| itch.io | Game-focused browser play and downloads. ZIP the Web export files with index.html at the archive root, create an HTML project, upload and enable browser play. [Official guide](https://itch.io/docs/creators/html5). |
| GitHub Pages | Static Web exports published from this repository. Select GitHub Actions under Settings → Pages, then add export, Pages-artifact upload and deployment steps. [Official guide](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages). |
| Cloudflare | An optional manual workflow exists at `.github/workflows/deploy.yml`; configuration is described in [CREDITS.md](CREDITS.md). |

The current Web preset disables threads and uses Compatibility rendering. Compare windowed/fullscreen play and the hosted/local Web export in a WebGL 2.0 desktop browser with hardware acceleration enabled. Separate slow loading from frame-time stutter: changing hosts mainly affects distribution; sustained stutter needs Godot profiling of scripts, physics and drawing. This version already reduces offscreen cone generation. Further profiling could guide lower-frequency visual effects, fewer repeated HUD updates or batched ground-item work while preserving offscreen animal simulation and actual sight tests. A native desktop build is another option on machines constrained by browser performance. [Godot 4.5 Web documentation](https://docs.godotengine.org/en/4.5/tutorials/export/exporting_for_web.html).

## Project and credits

The shared repository is owned by [sd5913](https://github.com/sd5913/Deepsleep-Dont-wake-up-chickens). Canvas submission and admin access for members were confirmed on 6 December 2026. This page records shared progress, implementation ownership and checks.

The project grew from the course's Catch the Light starter. Liu Pai used GPT to generate, select and repeatedly revise game images. ChatGPT/Codex assisted planning, coding, diagnosis, tests and documentation. Liu Yiqun contributed music/gameplay audio integration; bundled fonts include SIL OFL licenses. Full attribution, starter history, audio-source notes and publishing configuration are in [CREDITS.md](CREDITS.md).

Development references: [features and files](PROJECT_GUIDE.md) · [game framework](GAME_FRAMEWORK.md) · [powerups](ITEM_DESIGN.md) · [UI design](UI_DESIGN.md). Some design documents retain earlier iterations; current controls are described here.
