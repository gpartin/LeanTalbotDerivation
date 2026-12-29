# Derivation stages

The native authority is V40.5 / V3.7 at C19Core
`c4cc12f3c6b4e99cc7c6a2ce7bc9d0134d7729b7`.
The controlling specification and lock SHA-256 values are
`57b5efb0c7a2121d3c7c0f8bdf1db5f8d5d82b0e47b166c90dded42c4a61cb33` and
`aa0c54a4adb7a4cc34732a7f4ed6f0c84dc24c1792cdfc629b66cb1da963bc76`.

1. Prove the parity multiplier for the quarter revival and reconstruct
   both spatial copies in `Quarter.lean`.
2. Apply the native first-variation packet theorem in `Native.lean`.
   Relate a signed one-axis label to the native mode and remove the uniform
   carrier in the readout. Propagate the dispersion discrepancy and rounding
   error through the whole finite sum. Specialize to the quarter revival.
3. Invert the finite Fourier transform of the rational quadratic phase in
   `Rational.lean`. Interpret the inverse as spatial translations, then use
   the same bound for the native rational-time limit. Verify denominator
   four against independent parity, full-period return, and a two-mode
   sign example.

## Reused provider results

- Wigner `85913c3715a2ef8f3e4dcc72bae81f32d5b13ca2` supplies
  `grid_character`, `grid_modalRate`, `native_endpoint_power`,
  `scaledRate_tendsto`, `unitPhase_sub_le`, and `slowTick_floor_error`.
  Its uniform Wigner result controls quadratic phase-space data. This
  proof builds a wavefunction-norm estimate from the common mode lemmas.
- Speed Limit `b1d48f215dc5f649bb2c41dc993bbb6c33948c09` supplies
  `packet_native_step` for the same action and lattice.
- Mathlib's `ZMod.invDFT_apply` supplies the exact inverse on residues,
  so the proof handles composite and even denominators.

The local discovery report examined 41 checkouts. The public proof snapshot
was unavailable during discovery, and the public repository-name check
returned no Talbot owner. Discovery also identified occupied-background
counterexamples whose hypotheses differ from this free transverse sector.

## Strengthening scope and reuse decision

Baseline Talbot `13df2c97943ed614514273b3843d0419ac47c068` already
establishes the one-axis rational law. The missing implications are the
support of its coefficients, the product translation law on general 3D
input, and a quantitative rate at committed ticks. Use the existing
provider pins above. Occupied-background and interacting-wave results
use different hypotheses and do not transfer to this first-variation
proof. Local proof discovery covered 45 checkouts. The public discovery
index was unavailable.
