/-
Copyright 2026 The Formal Conjectures Authors.
Based on work copyright (c) 2024 Junyan Xu and on OpenAI's SmoothPoincare module.
Licensed under the Apache License, Version 2.0.
https://www.apache.org/licenses/LICENSE-2.0

This comparison adapts the universe lift from openai/math at
231fff3d84657fd4e36282e32c099d048bbe6b68. The two predicates are transcribed
from that release and from google-deepmind/formal-conjectures at
9097e2f90e66d2f6244209cb1c07f7120d17ec53, respectively.
-/
import Mathlib.Geometry.Manifold.Diffeomorph
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Topology.Homotopy.Equiv
import Mathlib.Util.Superscript

/-!
# Comparing the two smooth four-dimensional Poincaré statements

`targets_agree` checks definitional equality at every universe level.
`disproof_of_exotic_sphere` checks the deduction from the explicit geometric
witness used in the release. The proof that this witness exists lives in
`OAI.Yamabe.exotic_four_sphere_exists` in the external project.
-/

universe u

namespace SmoothFourSphereComparison

open scoped Manifold ContDiff ContinuousMap

local notation "ℝ^" n:65 => EuclideanSpace ℝ (Fin n)

local macro:max "𝕊" noWs n:superscript(term) : term =>
  `(Metric.sphere (0 : EuclideanSpace ℝ (Fin ($(⟨n.raw[0]⟩) + 1))) 1)

namespace LeftToSolve
def SmoothConjectureFor (n : ℕ) : Prop :=
  ∀ (M : Type u) [TopologicalSpace M] [T2Space M] [ChartedSpace (ℝ^n) M]
    [IsManifold (𝓡 n) ∞ M], M ≃ₕ 𝕊ⁿ → Nonempty (M ≃ₘ⟮𝓡 n, 𝓡 n⟯ 𝕊ⁿ)
end LeftToSolve

namespace OpenAI
def SmoothConjectureFor (n : ℕ) : Prop :=
  ∀ (M : Type u) [TopologicalSpace M] [T2Space M] [ChartedSpace (ℝ^n) M]
    [IsManifold (𝓡 n) ∞ M], M ≃ₕ 𝕊ⁿ → Nonempty (M ≃ₘ⟮𝓡 n, 𝓡 n⟯ 𝕊ⁿ)
end OpenAI

theorem targets_agree :
    LeftToSolve.SmoothConjectureFor.{u} 4 = OpenAI.SmoothConjectureFor.{u} 4 := rfl

namespace OpenAI

abbrev Coord4 := EuclideanSpace ℝ (Fin 4)

abbrev Sphere4 := ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1)

/-- Exoticity is unoriented. The homeomorphism also implies compactness,
Hausdorff separation and second countability. -/
def ExoticFourSphere (X : Type) [TopologicalSpace X] [ChartedSpace Coord4 X] : Prop :=
  IsManifold (𝓡 4) ∞ X ∧ Nonempty (X ≃ₜ Sphere4) ∧ ¬ Nonempty (X ≃ₘ⟮𝓡 4, 𝓡 4⟯ Sphere4)

/-- A smooth four-manifold homeomorphic but not diffeomorphic to the standard sphere exists. -/
def ExoticFourSphereExists : Prop :=
  ∃ (X : Type) (_ : TopologicalSpace X) (_ : ChartedSpace Coord4 X), ExoticFourSphere X

end OpenAI

variable {M : Type} [TopologicalSpace M] [ChartedSpace (ℝ^4) M]

/-- Pull back the charts along `ULift.down`, preserving the coordinate changes. -/
noncomputable local instance : ChartedSpace (ℝ^4) (ULift.{u} M) where
  atlas := Homeomorph.ulift.transOpenPartialHomeomorph '' atlas (ℝ^4) M
  chartAt x := Homeomorph.ulift.transOpenPartialHomeomorph (chartAt (ℝ^4) x.down)
  mem_chart_source x := mem_chart_source (ℝ^4) x.down
  chart_mem_atlas x := ⟨_, chart_mem_atlas (ℝ^4) x.down, rfl⟩

variable [IsManifold (𝓡 4) ∞ M]

local instance : IsManifold (𝓡 4) ∞ (ULift.{u} M) where
  compatible := by
    rintro _ _ ⟨e, he, rfl⟩ ⟨f, hf, rfl⟩
    change e.symm.trans f ∈ contDiffGroupoid ∞ (𝓡 4)
    exact (contDiffGroupoid ∞ (𝓡 4)).compatible he hf

/-- In the lifted charts both directions of `Equiv.ulift` have the same
coordinate expression as the identity of the original manifold. -/
private noncomputable def liftDiffeomorph : ULift.{u} M ≃ₘ⟮𝓡 4, 𝓡 4⟯ M where
  toEquiv := Equiv.ulift
  contMDiff_toFun x := by
    refine contMDiffAt_iff.mpr ⟨Homeomorph.ulift.continuous.continuousAt, ?_⟩
    exact (contMDiffAt_iff.mp (contMDiffAt_id (I := 𝓡 4) (n := ∞) (x := x.down))).2
  contMDiff_invFun x := by
    refine contMDiffAt_iff.mpr ⟨Homeomorph.ulift.symm.continuous.continuousAt, ?_⟩
    exact (contMDiffAt_iff.mp (contMDiffAt_id (I := 𝓡 4) (n := ∞) (x := x))).2

/-- One witness in `Type 0` refutes the site's conjecture in all universes. -/
theorem disproof_of_exotic_sphere (witness : OpenAI.ExoticFourSphereExists) :
    ¬ LeftToSolve.SmoothConjectureFor.{u} 4 := by
  rintro conjecture
  obtain ⟨M, _, _, _, ⟨homeo⟩, obstruction⟩ := witness
  let lift := liftDiffeomorph.{u} (M := M)
  let liftedHomeo := lift.toHomeomorph.trans homeo
  have : T2Space (ULift.{u} M) := liftedHomeo.symm.t2Space
  obtain ⟨diffeo⟩ := conjecture (ULift.{u} M) liftedHomeo.toHomotopyEquiv
  exact obstruction ⟨lift.symm.trans diffeo⟩

end SmoothFourSphereComparison

#print axioms SmoothFourSphereComparison.targets_agree
#print axioms SmoothFourSphereComparison.disproof_of_exotic_sphere
