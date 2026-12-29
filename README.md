# Fractional Talbot revivals from the C19 centered update

At a quarter of a revival, a finite-band free periodic matter wave becomes a
coherent sum of its original profile and a copy shifted by half the period.
Their respective amplitudes are `(1+i)/2` and `(1−i)/2` in the native
positive-time phase convention. At a rational fraction `p/q`, the exact
limiting profile is a sum of translates at spacing `2π/q`, with coefficients
given by normalized quadratic Gauss sums.

| Result | Lean declaration |
| --- | --- |
| Exact quarter-revival profile | `C19Talbot.quarter_revival` |
| Action-derived C19 packet at actual ticks | `C19Talbot.nativeEnvelope_action_step` |
| Uniform wavefunction error including tick rounding | `C19Talbot.nativeEnvelope_bound` |
| Quarter revival approached by native packets | `C19Talbot.native_quarter_revival` |
| Rational-time Gauss-sum translation law | `C19Talbot.rational_revival` |
| Rational revival approached by native packets | `C19Talbot.native_rational_revival` |
| Independent comparison at denominator four | `C19Talbot.gauss_quarter_agrees` |
| Two-mode phase sign control | `C19Talbot.quarter_two_mode_control` |

The native comparison uses a fixed finite band along one cube axis at a fixed
stable timestep. Its underlying packet is the free transverse first variation
of the unchanged V3.7 two-field action. The zero-mode carrier is removed in
the observed amplitude. The exact translated profiles describe the
long-wave limit. On each finite grid the theorem gives an error bound at
committed ticks. The comparison is with the continuum profile sampled on that
grid, including when a shifted copy itself falls between grid sites.

The rational-time theorem accepts any positive denominator, including even
denominators and unreduced fractions. Coefficients can vanish. The analytic
formula covers signed numerators, while the native-tick limit uses forward
time. No simulations enter the proof.

Run `python -X utf8 verify.py` with Lean 4.36.0. See [STAGES.md](STAGES.md)
and [RED_TEAM.md](RED_TEAM.md).

For the classical fractional Talbot effect, see
[Berry and Klein, *Integer, fractional and fractal Talbot effects*](https://research-information.bris.ac.uk/en/publications/integer-fractional-and-fractal-talbot-effects/).

## Three-dimensional law and error rate

For a reduced fraction with odd denominator q, every Gauss weight has
squared magnitude 1/q. With q = 2k, the squared magnitude is 2/q at labels
whose parity equals k's, and zero elsewhere. Exactly k labels survive.
The autocorrelation proof includes negative numerators and composite
denominators.

For arbitrary three-dimensional finite bands, each translated profile has
the product of the three single-axis weights. The quarter revival has
eight nonzero coefficients. Some input profiles can give coincident
translated waves by symmetry.

The native comparison now gives a bound proportional to (2π/L)^2 on
sufficiently fine grids. Its coefficient depends only on the fixed
timestep, the slow-time interval, the resolved modes and their amplitudes.
It includes the rounding down to an actual update tick. The bound
concerns the transverse first variation of the action and the sampled
continuum profile.

> [Support independent mathematical research](https://emergentphysicslab.com/sponsor)

## Research preprint

- [Published preprint v1.0](https://doi.org/10.5281/zenodo.25766807) and [concept DOI](https://doi.org/10.5281/zenodo.25766806).
- [Manuscript archive](paper/README.md).
- [LeanPool submission #1764](https://github.com/LeanPool/lean-pool/pull/1764) and [exact submitted source](https://github.com/gpartin/lean-pool/tree/025a61d118e0441c0cfdd580a7f3c1cdee7a4a9a). The submission was open and unmerged at preprint publication; it does not represent peer review or experimental confirmation.
