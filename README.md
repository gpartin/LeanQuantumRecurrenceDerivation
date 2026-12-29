# Quantum recurrence on a cubic lattice

Lean verifies three consequences of the free transverse tangent of the unchanged C19Core v40.5 centered action update.

1. **Arbitrarily late returns.** On any finite periodic lattice, every normalized positive-frequency transverse packet at a strictly full-band-stable timestep returns arbitrarily close to unit spatial overlap after any prescribed tick. The proof uses compactness of the joint finite phase orbit and Fourier Parseval.
2. **Exact eight-tick revival.** The same band-edge packet and stable timestep that give zero overlap at tick four give the entire original packet, up to a unit common phase, at tick eight.
3. **Infinite-lattice dephasing.** A nonzero square-summable Ehrenfest packet follows the native transverse recurrence at step `1/25` and has overlap tending to zero. Its unnormalized spatial overlap has norm at most `4 / n` for each positive tick `n`. The spectral weight is the absolute derivative of the exact centered C19 phase along one Brillouin coordinate. Each half-circle integral reduces to a bounded endpoint difference divided by `n`.

| Result | Lean declaration |
| --- | --- |
| Finite periodic recurrence | `C19Recurrence.periodic_late_return` |
| Tick four to tick eight | `C19Recurrence.orthogonal_four_revives_eight` |
| Positive infinite packet mass | `C19Recurrence.infinite_packet_mass_positive` |
| Quantitative infinite overlap decay | `C19Recurrence.infinite_overlap_bound` |
| Joint infinite-lattice witness | `C19Recurrence.native_infinite_dephasing_witness` |

The general extension establishes three related results.

| Result | Lean declaration |
| --- | --- |
| Ordinary dephasing for every continuous infinite-lattice spectrum at a strictly stable step | `C19Recurrence.infinite_overlap_dephases` |
| Explicit finite recurrence bound using the distinct occupied relative phases | `C19Recurrence.periodic_quantitative_revival` |
| Fixed-tick convergence of the same spectrum sampled on larger periodic lattices | `C19Recurrence.sampled_overlap_tendsto` |
| Escape of near-unit overlaps beyond each finite horizon after dephasing | `C19Recurrence.sampled_revival_escapes` |

The observable is a dimensionless spatial overlap of matter fields at integer coordinate ticks. All results concern the free transverse tangent derived from the action. The explicit inverse-tick decay bound applies to the specially weighted witness above. The general theorem provides decay without a universal rate. The derivation uses no simulations, external measurement rule or fitted terms.

## Reproduce

With Lean 4.36.0 installed, run `python -X utf8 verify.py` from a clean checkout. This builds the library and audits every owned compiled declaration. [STAGES.md](STAGES.md) records the exact C19Core, speed-limit and Ehrenfest pins. [RED_TEAM.md](RED_TEAM.md) documents the scope checks.

The classical reference is P. Bocchieri and A. Loinger, *Quantum Recurrence Theorem*, Physical Review 107 (1957), 337–338. https://doi.org/10.1103/PhysRev.107.337
