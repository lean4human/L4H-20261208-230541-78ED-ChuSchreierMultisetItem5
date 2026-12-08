import Mathlib.Data.Multiset.Interval
import Mathlib.Data.Multiset.Powerset

/-- The ground multiset for Section 5, item 5, with two copies below n. -/
def ChuSchreierItem5.ground (n : ℕ) : Multiset ℕ :=
  ((Finset.Icc 1 (n - 1)).val.bind fun i => Multiset.replicate 2 i) + {n}

/-- The number of distinct admissible submultisets. Only positive n are used. -/
def ChuSchreierItem5.count (n : ℕ) : ℕ :=
  ((ChuSchreierItem5.ground n).powerset.toFinset.filter fun F =>
    ∃ hn : n ∈ F, 3 * F.card ≤ 2 * F.toFinset.min' ⟨n, Multiset.mem_toFinset.2 hn⟩).card

def wishpool_target_prop : Prop :=
  let a := ChuSchreierItem5.count
  (a 1 = 0 ∧ a 2 = 1 ∧ a 3 = 1 ∧ a 4 = 2 ∧ a 5 = 3 ∧ a 6 = 5 ∧ a 7 = 8) ∧
  ∀ n : ℕ, 8 ≤ n →
    a n = a (n - 1) + 2 * a (n - 4) + a (n - 5) + a (n - 6) + a (n - 7)
