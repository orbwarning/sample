# OutRun 2.5D Racer Template for GameMaker

This repository is a compact GameMaker project template for building a pseudo-3D arcade racer inspired by the original OutRun-era road rendering style. It targets the current GameMaker 2026 project format (`.yyp` version `1.6`) and uses only code-drawn placeholder art, so you can open it and start replacing pieces with your own car, scenery, audio, and UI.

## Open the project

1. Install the current GameMaker release.
2. Open `OutRun25DTemplate.yyp` from the GameMaker start page.
3. Run the project. The included room `rm_race` contains `obj_racer_controller`, which draws and updates the whole template.

## Controls

- **Arrow keys / WASD**: steer and accelerate.
- **Space / Down / S**: brake.
- **R**: reset the run.

## What is included

- Segment-based 2.5D road projection with curves, hills, lane markers, grass, rumble strips, and horizon art.
- Tunable racing constants in `scr_racer_config`.
- Track generation, easing, segment lookup, and projection helpers in `scr_racer_math`.
- Primitive-based rendering helpers in `scr_racer_render`.
- A single controller object with Create, Step, Draw, and Draw GUI events.

## Suggested next steps

- Replace the code-drawn car and roadside props with sprites.
- Add traffic objects by placing per-segment metadata in `racer_build_track`.
- Add collision response when the player leaves the road or hits traffic.
- Add branching checkpoint routes for a closer OutRun-like structure.
- Add music, timer bonuses, and stage-end transitions.
