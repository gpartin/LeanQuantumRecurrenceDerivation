# Derivation plan and scope

The source is the unchanged v40.5 C19Core action at `c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`.
The canonical framework and lock SHA-256 values are
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33` and
`aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.

1. Reuse `packet_native_step`, `packet_native_overlap`, and `synthesis_parseval`
   at speed-limit revision `b1d48f215dc5f649bb2c41dc993bbb6c33948c09`.
   Prove simultaneous late returns of the native unit roots and transfer to
   the spatial overlap. This is the free transverse tangent with coordinate ticks.
2. Reuse the same periodic spectral-edge preparation and the interior-step
   theorem. Prove exact tick-eight revival and link to the tick-four zero.
3. Reuse `packet_recurrence` and synthesis from Ehrenfest at
   `049346ea26f5c6586df445a10e1ab30d898239d9`, which pins the same C19Core.
   Keep the infinite-torus spectral measure distinct from the finite sum.
   Verify any nondegeneracy condition on the actual C19 phase before calling
   an analytical dephasing criterion an unconditional native example.

The readout is spatial matter overlap of the free derived sector. It is
neither an operational detector probability nor a statement about the full
nonlinear evolution. The live native update enters through its first variation.
All checks are analytical Lean proofs.

## General recurrence and dephasing extension

1. Reuse `angle_fiber_derivative` and `timeRoot_eq_angle` at owner release `ccf798703bb7ae84781caf6db914337ca4202e9f`. Prove that Lebesgue-null phase sets have Haar-null preimages. Use the one-dimensional Jacobian on the two monotone halves of each nonflat fiber, then Fubini. Riemann–Lebesgue applies to the pushforward of every integrable spectral weight, with the native site autocorrelation supplied by Ehrenfest Parseval. The transverse tangent and both provider pins stay unchanged.
2. Keep the unbounded-existence theorem and add a finite-box pigeonhole bound on the distinct occupied relative phases, allowing any prescribed minimum tick.
3. Compare periodic samples against the infinite torus integral at each fixed tick. Translate the grid by any torus shift and reindex its lattice part. Uniform continuity controls the remaining subcell shift, and the Haar integral averages the translated grids. Use the literal periodic and infinite Parseval readouts and the verified sign conversion. A finite union of the fixed-tick convergence statements excludes near-unit overlap on every prescribed finite interval after dephasing.

The strict stability interval and free transverse scope are gates for every claim. Absolute continuity must be derived from the actual phase, and the finite/infinite bridge must use the same normalized spectrum. No simulations, postulate-based time evolution, or fitted constants.
