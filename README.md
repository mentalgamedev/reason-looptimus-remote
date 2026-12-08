# Looptimus Remote for Reason

An unofficial Reason Remote codec for the **Loop Community Looptimus** foot controller.

## Two behaviors in one codec (v2.0.0)

Each MIDI note exposes two independently assignable Remote items:

| Control label | Remote input type | Note On | Note Off |
| --- | --- | --- | --- |
| Original label (no suffix) | value | 127 | 0 |
| Original label + ` [Standard]` | button | 1 | 0 |

Use the unsuffixed item for controls that require an explicit high-to-low transition (e.g. Warp Looper triggers). Use the [Standard] item for conventional Reason Remote Override controls (e.g. Next Target Track). Both work in the same project with one MIDI input. No external configurator is required.

The codec sends both logical events for every incoming note. If you assign both variants of the same physical note, both targets may respond. Use different switches unless that is intentional.

## Why this exists

Some Reason Remote Override assignments with the Looptimus originally required two physical presses to trigger. Version 1.0 solved this by exposing every note as a value control, but that behavior is not suitable for all targets. Version 2.0 retains the original momentary controls and appends normal button controls. A separate experimental codec was tested in Reason 14: standard Next Target Track and momentary Warp Next Loop worked simultaneously. MIDI Learn selected the [Standard] variant in that test; use manual selection to choose the other variant.

## Installation / upgrading

1. Close Reason completely.
2. Download or clone this repository.
3. Run `Install Looptimus Momentary.bat`.
4. Start Reason.
5. For existing installations, retain your original **Loop Community / Looptimus Momentary** control surface and MIDI input. If you tested the experimental codec, disconnect that surface and restore the original one. Do not connect both to the same MIDI port.
6. For new installations, open Settings / Preferences -> MIDI, choose Add manually, and select Manufacturer: Loop Community; Model: Looptimus Momentary; MIDI In: your Looptimus MIDI port. MIDI Out is optional.
7. Open a copy of an existing song and verify its original mappings before changing anything. The original model, filenames, item labels and first 128 item indices are unchanged to maximize compatibility. Persistence of existing mappings across the upgrade must still be verified in Reason.
8. To assign a control, open Edit Remote Override Mapping. MIDI Learn may select [Standard]. Disable Learn and manually select the unsuffixed item with the same MIDI note number for a momentary trigger, or select [Standard] for a normal button.

The bank/button labels are legacy labels, assuming a zero-based sequential MIDI note layout. On the tested controller, physical Bank 01 A sent MIDI note 1, corresponding to the legacy label Bank 01 B - C#-2 (001). Use MIDI Learn or the numeric note identifier to identify your switch, not the bank label alone. Labels are intentionally unchanged to avoid risking existing overrides; the complete physical layout has not been verified.

## Uninstall / rollback

Close Reason and run `Uninstall Looptimus Momentary.bat` to remove only the original-model codec files, then restart Reason. To restore v1.0, download the [original version](https://github.com/mentalgamedev/reason-looptimus-remote/tree/2389a8f4f541e0113f5d2651967de37b4ad5a1c8) and run its installer with Reason closed. Back up your Reason songs and configuration before changing mappings. The experimental codec has its own installer and uninstaller on the experimental branch.

## Verification

The dual behavior was tested on a Loop Community Looptimus in Reason 14 with Warp Looper. The standalone Lua test (`lua tests/dual_controls.lua` from the repository root) checks all notes and MIDI channels using a mocked Remote API; it cannot establish Reason's override persistence or hardware behavior.

## Disclaimer

This is an unofficial community project, not affiliated with or endorsed by Loop Community, Reason Studios, or the developer of Warp Looper.

## Development note

This codec and documentation were developed with substantial assistance from OpenAI's ChatGPT. The repository owner described the problem, tested the codec on physical hardware and in Reason, and reported the observed behavior. AI is not part of the codec itself and is not used when it runs.

## License

MIT. See [LICENSE](LICENSE).
