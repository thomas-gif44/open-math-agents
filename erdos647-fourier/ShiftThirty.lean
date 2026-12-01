import Mathlib.NumberTheory.Divisors
import Mathlib.Tactic.NormNum

/-!
A subprogression of the residue class N = 1287 mod 46189, with n = 2520 N.
Every point violates the Erdős–Selfridge inequality at shift 30.
The proof supplies 33 distinct divisors. It uses only kernel reduction for
the small finite checks.
-/

namespace Erdos647Fourier

def progression (t : ℕ) : ℕ := 453745992019320 + 2821742870506560 * t

private def seed : Finset ℕ :=
  [1, 2, 3, 5, 6, 10, 15, 30, 359, 367, 718, 734, 1077, 1101, 1795, 1835,
   2154, 2202, 3590, 3670, 5385, 5505, 10770, 11010, 131753, 263506,
   395259, 658765, 790518, 1317530, 1976295, 3952590].toFinset

private theorem seed_card : seed.card = 32 := by decide
private theorem seed_dvd : ∀ e ∈ seed, e ∣ 3952590 := by decide
private theorem seed_le : ∀ e ∈ seed, e ≤ 3952590 := by decide

theorem in_residual_progression (t : ℕ) :
    progression t =
      701620920 + 931170240 * (7 + 23 * (21186 + 131753 * t)) := by
  unfold progression
  omega

theorem in_residue_class (t : ℕ) :
    ∃ j : ℕ, progression t = 2520 * (1287 + 46189 * j) := by
  refine ⟨3898286 + 24242552 * t, ?_⟩
  unfold progression
  omega

theorem shift_thirty (t : ℕ) :
    30 + 2 < (progression t - 30).divisors.card := by
  let m := progression t - 30
  have hm : 3952590 < m := by dsimp [m, progression]; omega
  have hpos : m ≠ 0 := by omega
  have hd : 3952590 ∣ m := by
    refine ⟨114797131 + 713897184 * t, ?_⟩
    dsimp [m, progression]
    omega
  have hnot : m ∉ seed := fun h => (Nat.not_le_of_lt hm) (seed_le m h)
  have hsub : insert m seed ⊆ m.divisors := by
    intro e he
    rcases Finset.mem_insert.mp he with rfl | he
    · exact Nat.mem_divisors_self _ hpos
    · exact Nat.mem_divisors.mpr ⟨(seed_dvd e he).trans hd, hpos⟩
  have hcard := Finset.card_le_card hsub
  rw [Finset.card_insert_of_notMem hnot, seed_card] at hcard
  exact hcard

theorem fails_erdos_budget (t : ℕ) :
    ¬ (∀ k : ℕ, 0 < k → k < progression t →
      (progression t - k).divisors.card ≤ k + 2) := by
  intro h
  have hlarge : 30 < progression t := by unfold progression; omega
  exact (Nat.not_le_of_lt (shift_thirty t)) (h 30 (by decide) hlarge)

end Erdos647Fourier
