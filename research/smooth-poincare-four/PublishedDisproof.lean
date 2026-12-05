/-
Copyright 2026 The Formal Conjectures Authors.
Statement adapted from Junyan Xu's formulation (copyright 2024) and
google-deepmind/formal-conjectures. Licensed under Apache 2.0.
https://www.apache.org/licenses/LICENSE-2.0
-/
import OAI.Geometry.SmoothPoincare

/-!
# Disproof of the Left to Solve dimension-four target

Run this file in the `lean` project of openai/math at
231fff3d84657fd4e36282e32c099d048bbe6b68, after building
`OAI.Geometry.SmoothPoincare`. It uses the proof module from the release.

The statement below unfolds
`PoincareConjecture.poincare_conjecture.variants.smooth_dimension_four`
at google-deepmind/formal-conjectures revision
9097e2f90e66d2f6244209cb1c07f7120d17ec53 and negates it.
-/

universe u

open scoped Manifold ContDiff ContinuousMap

local notation "Model₄" => EuclideanSpace ℝ (Fin 4)
local notation "Sphere₄" => ↥(Metric.sphere (0 : EuclideanSpace ℝ (Fin (4 + 1))) 1)

theorem OMA.disproof :
    ¬ (∀ (M : Type u) [TopologicalSpace M] [T2Space M] [ChartedSpace Model₄ M]
        [IsManifold (𝓡 4) ∞ M],
        M ≃ₕ Sphere₄ → Nonempty (M ≃ₘ⟮𝓡 4, 𝓡 4⟯ Sphere₄)) :=
  OAI.Geometry.SmoothPoincare.smooth_dimension_four_false.{u}

#print axioms OMA.disproof
