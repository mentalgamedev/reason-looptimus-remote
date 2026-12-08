# Dual-control experiment (0.1.0)

This is a proof of concept, not a replacement for the stable codec. No original files are changed. Each MIDI note emits both a value item (127/0) and a button item (1/0), with distinct indices. The original unsuffixed labels represent triggers; appended labels ending in [Standard] represent conventional buttons. The distinct surface model is intentionally isolated, so existing mappings may need to be recreated for this experiment.

## Install / test (Windows)
1. Save your existing session and close Reason. Run `Install Looptimus Dual Experimental.bat`.
2. Start Reason, create a blank test song. In MIDI settings, disconnect the MIDI input from the old Looptimus surface (or disable/remove it after noting its configuration). Do not assign both surfaces to the same MIDI port.
3. Add manually: Loop Community / Looptimus Dual Experimental; select Looptimus MIDI In. MIDI Out optional.
4. Open Edit Remote Override Mapping on a normal toggle (e.g. mixer Mute). Select the experimental surface and manually select a bank/switch entry ending in [Standard]. Turn off Learn if necessary. Check that the first stomp changes state, the second changes it back.
5. On a Warp trigger (e.g. track selection), manually select a DIFFERENT footswitch's unsuffixed entry. Test several presses. Both control behaviors should work in the same session.
6. Repeat using the opposite variants on the same target controls (remove the previous mapping first) to confirm the difference.
7. Test MIDI Learn separately: which variant does Reason select on a stomp? Try several switches. If ambiguous, manual selection is expected.
8. Optionally test mapping both variants of the same physical note to different controls; both may fire, by design. Avoid that overlap unless intended.
9. Save/reopen the test song and verify assignments persist.

Report the exact targets, selected item labels, observed first/second press behavior, and whether both types appear in the manual list. Note if Reason refuses the surface or if the list is truncated.

## Rollback
Remove the experimental surface in MIDI settings, restore the original Looptimus Momentary surface and its MIDI input, and reopen the original song. To remove the experimental files, close Reason and run `Uninstall Looptimus Dual Experimental.bat`. The original files remain installed.

## Standalone logic test
`lua tests/dual_controls.lua` checks the routing for all notes and all MIDI channels using a mocked Remote API. This cannot verify actual Reason mapping semantics, learn behavior or hardware behavior.
