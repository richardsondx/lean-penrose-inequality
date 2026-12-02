import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# lean-penrose-inequality, Tier 1 pilot

This library states the Penrose inequality in Lean and proves its
first steps.

The Riemannian Penrose inequality bounds the area of the
outermost minimal surface of an asymptotically flat 3-manifold
with nonnegative scalar curvature by its ADM mass:
A <= 16 * pi * M^2. Huisken and Ilmanen proved it in 2001 with
inverse mean curvature flow, for one black hole. Bray proved it
in 2001 for several black holes, with the conformal flow. The
general spacetime Penrose inequality is the statement class of
Commons PC-000023. Penrose proposed it in 1973 as a test of
cosmic censorship. The general case is open.

The OpenRSI problem this library states:
1. Commons PC-000023, the spacetime Penrose inequality class.
The Riemannian case is its proved special case.

This file proves the first consequences of the inequality: the
mass lower bound, the Hawking mass bound, the areal radius form,
and the Schwarzschild saturation case. It states the Riemannian
result and the spacetime statement. It does not prove them.
GAP.md names each gap.

## How the recorded data works

A manifold in the class has numbers that the first arguments use:
the ADM mass M and the outermost minimal surface area A.
`PenroseData` records those numbers and the sign of the area.
The theorems here run on the recorded numbers. They are exact.
Their scope is the recorded class, and the README says so. The
step from a smooth manifold to the recorded numbers is GAP
item G1.
-/

namespace PenroseInequality

/-- One data set for the Penrose inequality, at the level of
recorded numbers: the ADM mass `admMass` and the area
`horizonArea` of the outermost minimal surface. -/
structure PenroseData where
  /-- The ADM mass M. -/
  admMass : ℝ
  /-- The outermost minimal surface area A. -/
  horizonArea : ℝ
  area_nonneg : 0 ≤ horizonArea

/-- The Penrose inequality for one data set:
A <= 16 * pi * M^2. -/
def PenroseInequality (d : PenroseData) : Prop :=
  d.horizonArea ≤ 16 * Real.pi * d.admMass ^ 2

/-- The Riemannian Penrose inequality, as a recorded schema form.
`Admissible` is a parameter. It stands for asymptotically flat
with nonnegative scalar curvature. Nothing in this file ties the
parameter to real manifolds. Tying it to real manifolds is the
GAP step. This file does not prove this statement. Source:
Huisken and Ilmanen, The inverse mean curvature flow and the
Riemannian Penrose inequality, J. Differential Geom. 59 (2001);
Bray, Proof of the Riemannian Penrose inequality using the
positive mass theorem, J. Differential Geom. 59 (2001). -/
def RiemannianPenroseStatement (Admissible : PenroseData → Prop) :
    Prop :=
  ∀ d : PenroseData, Admissible d → PenroseInequality d

/-- The spacetime Penrose inequality, as a recorded statement.
This is the statement class of Commons PC-000023.
`SpacetimeAdmissible` is a parameter. It stands for an
asymptotically flat initial data set that obeys the dominant
energy condition. The recorded form bounds the recorded apparent
horizon area. The standard spacetime form bounds the least area
needed to enclose the outermost apparent horizon. The recorded
form is therefore stronger. It is not the standard claim. This
file does not prove this statement. The general case is open.
Source: Penrose, Naked singularities, Ann. New York Acad. Sci.
224 (1973). -/
def SpacetimePenroseStatement
    (SpacetimeAdmissible : PenroseData → Prop) : Prop :=
  ∀ d : PenroseData, SpacetimeAdmissible d → PenroseInequality d

/-- First consequence: the mass lower bound in squared form,
A / (16 * pi) <= M^2. -/
theorem mass_lower_bound (d : PenroseData)
    (h : PenroseInequality d) :
    d.horizonArea / (16 * Real.pi) ≤ d.admMass ^ 2 := by
  have hpi : (0 : ℝ) < 16 * Real.pi := by positivity
  rw [div_le_iff₀ hpi]
  unfold PenroseInequality at h
  linarith

/-- The Hawking mass of the surface, in the recorded form:
mH = sqrt (A / (16 * pi)). The full Hawking mass carries a mean
curvature term. The minimal surface has zero mean curvature, so
the recorded form is exact on this class. The field-level
definition is GAP item G4. -/
noncomputable def hawkingMass (d : PenroseData) : ℝ :=
  Real.sqrt (d.horizonArea / (16 * Real.pi))

/-- The Hawking mass is nonnegative. -/
theorem hawkingMass_nonneg (d : PenroseData) :
    0 ≤ hawkingMass d :=
  Real.sqrt_nonneg _

/-- The Hawking mass squared is A / (16 * pi). -/
theorem hawkingMass_sq (d : PenroseData) :
    hawkingMass d ^ 2 = d.horizonArea / (16 * Real.pi) := by
  unfold hawkingMass
  exact Real.sq_sqrt (div_nonneg d.area_nonneg (by positivity))

/-- Second consequence: the inequality gives mH <= M, for
nonnegative mass. This is one direction only. -/
theorem hawkingMass_le (d : PenroseData) (h : PenroseInequality d)
    (hM : 0 ≤ d.admMass) : hawkingMass d ≤ d.admMass := by
  unfold hawkingMass
  calc Real.sqrt (d.horizonArea / (16 * Real.pi))
      ≤ Real.sqrt (d.admMass ^ 2) :=
        Real.sqrt_le_sqrt (mass_lower_bound d h)
    _ = d.admMass := Real.sqrt_sq hM

/-- The areal radius of the surface: r = sqrt (A / (4 * pi)).
A sphere of areal radius r has area 4 * pi * r^2. -/
noncomputable def areaRadius (d : PenroseData) : ℝ :=
  Real.sqrt (d.horizonArea / (4 * Real.pi))

/-- The areal radius squared is A / (4 * pi). -/
theorem areaRadius_sq (d : PenroseData) :
    areaRadius d ^ 2 = d.horizonArea / (4 * Real.pi) := by
  unfold areaRadius
  exact Real.sq_sqrt (div_nonneg d.area_nonneg (by positivity))

/-- Third consequence: the Penrose inequality in radius form.
The areal radius is at most 2 * M, for nonnegative mass. -/
theorem penrose_in_radius_form (d : PenroseData)
    (h : PenroseInequality d) (hM : 0 ≤ d.admMass) :
    areaRadius d ≤ 2 * d.admMass := by
  have h1 : d.horizonArea / (4 * Real.pi)
      ≤ (2 * d.admMass) ^ 2 := by
    have hpi : (0 : ℝ) < 4 * Real.pi := by positivity
    rw [div_le_iff₀ hpi]
    unfold PenroseInequality at h
    nlinarith [h]
  calc areaRadius d
      = Real.sqrt (d.horizonArea / (4 * Real.pi)) := rfl
    _ ≤ Real.sqrt ((2 * d.admMass) ^ 2) := Real.sqrt_le_sqrt h1
    _ = 2 * d.admMass :=
        Real.sqrt_sq (mul_nonneg (by norm_num) hM)

/-- The Schwarzschild data of mass M: horizon area 16 * pi * M^2.
The Schwarzschild horizon has radius 2 * M and area
4 * pi * (2 * M)^2. -/
noncomputable def schwarzschildData (M : ℝ) (hM : 0 ≤ M) :
    PenroseData where
  admMass := M
  horizonArea := 16 * Real.pi * M ^ 2
  area_nonneg := by positivity

/-- The Schwarzschild area value. -/
theorem schwarzschild_area (M : ℝ) (hM : 0 ≤ M) :
    (schwarzschildData M hM).horizonArea
      = 16 * Real.pi * M ^ 2 :=
  rfl

/-- This theorem proves the inequality for Schwarzschild data.
Equality is the separate theorem `schwarzschild_area`. The
rigidity statement, that equality forces Schwarzschild, is
GAP item G5. -/
theorem schwarzschild_saturates (M : ℝ) (hM : 0 ≤ M) :
    PenroseInequality (schwarzschildData M hM) :=
  le_of_eq (schwarzschild_area M hM)

/-- Fourth consequence: zero ADM mass forces zero horizon area,
under the inequality. A complete data set with no mass holds no
black hole. This is the first step of the rigidity picture. -/
theorem zero_mass_no_horizon (d : PenroseData)
    (h : PenroseInequality d) (hM : d.admMass = 0) :
    d.horizonArea = 0 := by
  unfold PenroseInequality at h
  rw [hM] at h
  simp at h
  exact le_antisymm h d.area_nonneg

end PenroseInequality

#print axioms PenroseInequality.mass_lower_bound
#print axioms PenroseInequality.hawkingMass_nonneg
#print axioms PenroseInequality.hawkingMass_sq
#print axioms PenroseInequality.hawkingMass_le
#print axioms PenroseInequality.areaRadius_sq
#print axioms PenroseInequality.penrose_in_radius_form
#print axioms PenroseInequality.schwarzschild_area
#print axioms PenroseInequality.schwarzschild_saturates
#print axioms PenroseInequality.zero_mass_no_horizon
