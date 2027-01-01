# LeanPool acceptance and owner parity

[LeanPool PR #1764](https://github.com/LeanPool/lean-pool/pull/1764) merged on December 31, 2026 at 22:02:39 UTC.

- [Immutable accepted source](https://github.com/LeanPool/lean-pool/tree/6bf030bbbef6507eb03412a339e0b151ee54d020/LeanPool/C19Talbot)
- [Accepted project card](https://github.com/LeanPool/lean-pool/blob/6bf030bbbef6507eb03412a339e0b151ee54d020/LeanPool/projects/fractional-talbot-revivals.yaml)
- [Maintainer reuse refactor 025a61d](https://github.com/LeanPool/lean-pool/commit/025a61d118e0441c0cfdd580a7f3c1cdee7a4a9a)
- [Maintainer named subtype projection patch 357d28a](https://github.com/LeanPool/lean-pool/commit/357d28a3ba0fb770d3539d2f9dc408c927583681)
- [Original owner proof pin](https://github.com/gpartin/LeanTalbotDerivation/tree/1a747f09e381de0f6479f3cd3bbd06c3958e70e8), [immutable preprint v1.0](https://doi.org/10.5281/zenodo.25766807)
- [Owner parity PR #5](https://github.com/gpartin/LeanTalbotDerivation/pull/5), [verified head](https://github.com/gpartin/LeanTalbotDerivation/tree/9e246ebdeb347d585ebb5a85a2822cbbeb172470)

## Scope and contributor provenance

Maintainer Vasily Ilin refactored reuse of the shared readout, dispersion and Gauss proof machinery and clarified the exact accepted scope. His final patch replaced six positional subtype projections with named projections. Owner PR #5 backported the named projections, reindexing equivalence, product-support counting, continuity-based small-rate preparation and existing owner Wigner phase-addition lemma in `GaussSupport`, `Quarter`, `Spatial` and `SpatialRate`. It retained the owner standalone finite Fourier proof, public theorem statements and original pinned dependencies. Importing LeanPool, WaveTurbulence and TauCeti was unnecessary for the independent owner package; the other shared-output refactors remain in LeanPool.

The accepted result concerns a fixed finite scalar Fourier band on the stable free positive-frequency transverse branch: the carrier-removed amplitude at committed ticks approaches rational-time translated profiles, with quadratic grid error on sufficiently fine grids uniformly over bounded forward slow-time intervals. The general three-dimensional quarter profile has eight weighted translates. No arbitrary finite-grid revival, nonlinear evolution or physical measurement is claimed. Formal acceptance is not peer review or experimental confirmation.

The DOI, original owner source pin, manuscript and archived figures stay unchanged.

## Attribution and licensing notices

Original owner code remains under [MIT](LICENSE). The backported proof-maintenance contributions by Vasily Ilin originate from the accepted LeanPool files, whose source headers refer to Apache-2.0. Their exact commits and source tree are linked above. The upstream [Apache License 2.0](LICENSES/Apache-2.0.txt) is reproduced byte-for-byte from the accepted LeanPool merge, and the four affected files carry a narrow attribution/backport notice. This does not replace the original owner-wide MIT license.

## Exact quadratic coefficient provider parity and phase extension

The later accepted LeanPool snapshot [a861f6d2](https://github.com/LeanPool/lean-pool/tree/a861f6d25d262ad87f6a524b6c299c4786f80e72/LeanPool/C19Talbot) already uses Scott Armstrong's WaveTurbulence complete Gauss sums and TauCeti's odd cyclic quadratic modules in the magnitude proof. The owner now preserves these accepted Rational and GaussSupport definitions and proofs; imports are adapted only to owner paths. The independently reusable [CompleteGauss module](https://github.com/LeanPool/lean-pool/blob/a861f6d25d262ad87f6a524b6c299c4786f80e72/LeanPool/WaveTurbulence/Foundations/WeylSums/CompleteGauss.lean) is vendored byte-exact (Git blob `b66efad27cfea52f28b55666b4411b1931fb14fa`, Scott Armstrong, Apache-2.0) in `LeanTalbotDerivation/External/WaveTurbulenceCompleteGauss.lean`. Original upstream [WaveTurbulence-dev 139ea3aa](https://github.com/scottnarmstrong/WaveTurbulence-dev/tree/139ea3aa8612a59f3c271c78966aeea237bdc06b) pins Lean 4.35, so no incompatible package or recursive LeanPool dependency is introduced. The exact accepted provider imports only Mathlib and is built/audited in the existing owner environment. The provider header and Apache license are retained. No provider or previously accepted refactor lines are counted as newly derived work. New proof content uses the same accepted private square-completion/character-sum bridges for a full complex Gauss-sign coefficient and the native committed-tick packet limits (including the spatial quadratic grid-rate), not a duplicate norm proof.
