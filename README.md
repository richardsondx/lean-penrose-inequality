# lean-penrose-inequality

[![Lean](https://github.com/richardsondx/lean-penrose-inequality/actions/workflows/lean.yml/badge.svg)](https://github.com/richardsondx/lean-penrose-inequality/actions/workflows/lean.yml)
[![Lean 4](https://img.shields.io/badge/Lean-v4.36.0-blue)](https://github.com/leanprover/lean4/releases/tag/v4.36.0)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)


The Penrose inequality in Lean. The library states the Riemannian Penrose inequality and the spacetime Penrose inequality as Lean statements. It proves the first consequences of the inequality: the mass lower bound, the Hawking mass bound, the areal radius form, the Schwarzschild saturation case, and the zero mass case. Lean checks every theorem.

## Part of Physics in Lean

This project is part of [Physics in Lean](https://github.com/richardsondx/physics-in-lean). Physics in Lean builds the Lean libraries that physics needs. Lean checks every definition in the program.

## Where it sits

| **UPSTREAM** · [Mathlib](https://github.com/leanprover-community/mathlib4) ↑ |
| --- |
| Mathlib gives the base: manifolds, analysis, and algebra. This project builds on that base. |
| **THIS PROJECT** |
| A Tier 1 pilot. It builds on Mathlib v4.36.0. It states its problems at the level of recorded numbers: ADM mass and horizon area. It builds on no floor repo. |
| **ADJACENT** · [Physlib](https://github.com/leanprover-community/physlib) → · [CSLib](https://github.com/leanprover/cslib) → |
| Physlib is the community physics library in Lean. CSLib is the community computer science library in Lean. This project is separate from both. |

## Status

Pilot done. Tier 1, 2 Dec 2026, independent checker verdict v01.

Audit, 2 Dec 2026: Penrose inequality 0 files in Physlib, 0 in Mathlib. ADM mass 0 and 0. Minimal surface 0 and 0. Inverse mean curvature 0 and 0. Huisken 0 and 0. Bray 0 and 0.

## What Lean has checked

Nine proved theorems, all inside the axiom allowlist. Each one depends on exactly these axioms: propext, Classical.choice, Quot.sound.

- `mass_lower_bound` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the mass lower bound in squared form, A / (16 * pi) <= M^2.
- `hawkingMass_nonneg` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the Hawking mass is nonnegative.
- `hawkingMass_sq` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the Hawking mass squared is A / (16 * pi).
- `hawkingMass_le` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the inequality gives mH <= M, for nonnegative mass. One direction only.
- `areaRadius_sq` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the areal radius squared is A / (4 * pi).
- `penrose_in_radius_form` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the areal radius is at most 2 * M, for nonnegative mass.
- `schwarzschild_area` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the Schwarzschild data has horizon area 16 * pi * M^2.
- `schwarzschild_saturates` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): the theorem proves the inequality for Schwarzschild data. Equality is the separate theorem `schwarzschild_area`.
- `zero_mass_no_horizon` in [lean/PenroseInequality.lean](lean/PenroseInequality.lean): zero ADM mass forces zero horizon area, under the inequality.

Two statements sit in the same file, stated and not proved:

- `RiemannianPenroseStatement`: a recorded schema form of the Riemannian Penrose inequality, Huisken and Ilmanen 2001, Bray 2001. Its `Admissible` parameter stands for asymptotically flat with nonnegative scalar curvature. Tying it to real manifolds is the GAP step.
- `SpacetimePenroseStatement`: the spacetime Penrose inequality, the statement class of PC-000023.

`PenroseInequality` is the predicate the statements use: the inequality for one data set, A <= 16 * pi * M^2.

Lean exits 0, no sorry, no admit.

## What this project covers

- The Penrose inequality at the level of recorded numbers: ADM mass M and outermost minimal surface area A.
- The mass lower bound in squared form.
- The Hawking mass of a minimal surface, with its square and its bound.
- The areal radius form of the inequality.
- The Schwarzschild saturation case.
- The zero mass case.
- Lean statements of the Riemannian theorem and the spacetime problem.

## What this project does not claim

- It does not solve PC-000023.
- It does not prove the Riemannian Penrose inequality. It states it, and proves consequences of the inequality at recorded level.
- It does not build an asymptotically flat manifold, an ADM mass integral, or a minimal surface in Lean. GAP.md names those steps.
- It does not prove rigidity: equality at field level forcing Schwarzschild. GAP.md item G5 names that step.
- It does not claim any open problem as proved.

Those items stay open. See [GAP.md](GAP.md).

## How to build and check it

Baseline: Lean v4.36.0, Mathlib v4.36.0.

```bash
lake build PenroseInequality
```

Exit 0, no sorry. The check script in the expansion kit compiles lean/PenroseInequality.lean against the pinned Mathlib and prints the axioms.

Every file must pass with exit 0. Every file must have no sorry. Every file may use only three axioms: propext, Classical.choice, and Quot.sound.

## The rules

- Every item needs Lean exit 0, no sorry, and only three axioms: propext, Classical.choice, and Quot.sound.
- A definition with no theorem is a definition. We label a theorem about algebra as algebra.
- We claim no proof unless Lean checks it. Each gap file lists every hypothesis with no Lean proof. For each one, it names the paper and theorem that prove it in mathematics. If no paper proves it, the file says `open`.
- AI tools draft the Lean code. Lean checks every claim. An independent judge pass checks each claim against the files. A human approves each push.

## Prior work

Physlib holds no Penrose inequality file, no ADM mass file, and no minimal surface file. Mathlib holds none either. The 3 Mathlib hits for the word Penrose are the Penrose string diagram widget for category theory. This project is the first Lean statement of the inequality in either library. The audit is in the expansion run workspace, file evidence/audit-u4.txt.

## Citing the project

To cite this library, use:

```bibtex
@misc{lean-penrose-inequality,
  author = {Dackam, Richardson and the Physics in Lean community},
  title = {lean-penrose-inequality: The Penrose inequality in Lean},
  year = {2026},
  publisher = {GitHub},
  journal = {GitHub repository},
  howpublished = {\url{https://github.com/richardsondx/lean-penrose-inequality}},
}
```

Cite the hub for the program as a whole. Cite this repo for this library only.

## Author

Richardson Dackam, independent researcher, Toronto, Canada.
LinkedIn: https://linkedin.com/in/richardsondx
X: https://x.com/RichardsonDx

## License

MIT. See LICENSE.
