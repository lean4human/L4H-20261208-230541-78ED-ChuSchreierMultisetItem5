-- trureturing-ref: 28ebd83de70cc263bb273b1f5140cffafc25301c
import Target
import D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo

open scoped BigOperators

open D5.S1.Recurrence.SchreierMultisets.ChuSchreierMultisetProblemTwo
  (a c family item5_positive problem2_positive)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  dsimp only
  constructor
  · have hcount (m : ℕ) (hm : 0 < m) :
        ChuSchreierItem5.count m =
          ∑ r : Fin 2, c 2 3 2 (by decide) (((2 : ℕ) : ℤ) * m - ((3 : ℕ) : ℤ) - r.val) := by
      change (family 2 3 2 m).card = _
      simpa only [a, ite_eq_right hm.ne'] using
        (problem2_positive 2 3 2 (by decide) (by decide) (by decide)).2.2.2.2.2.2.1 m
    rw [hcount 1 (by decide), hcount 2 (by decide), hcount 3 (by decide),
      hcount 4 (by decide), hcount 5 (by decide), hcount 6 (by decide), hcount 7 (by decide)]
    simp only [Fin.sum_univ_two]
    decide +kernel
  · intro n hn
    have h := item5_positive n hn
    dsimp only at h
    change (family 2 3 2 n).card =
      (family 2 3 2 (n - 1)).card + 2 * (family 2 3 2 (n - 4)).card +
        (family 2 3 2 (n - 5)).card + (family 2 3 2 (n - 6)).card +
        (family 2 3 2 (n - 7)).card
    exact_mod_cast h
