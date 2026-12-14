-- trureturing-ref: 5c944556f920f3b2806b458e82866ad0544e7b5b
import Target
import D5.S1.Digit.EqualBinaryRunBridge

open D5.S1.Digit.EqualBinaryRunBridge

private theorem matched_eq (runs : List (List ℕ)) :
    oeisA386705Matched runs ↔ Matched runs := by
  induction runs using List.twoStepInduction with
  | nil => simp only [oeisA386705Matched, Matched]
  | singleton run => simp only [oeisA386705Matched, Matched]
  | cons_cons ones zeros rest hRest _ =>
    simp only [oeisA386705Matched, Matched, hRest]

private theorem row_eq (n : ℕ) : oeisA386705Row n = row n := by
  ext m
  simp only [oeisA386705Row, row, Finset.mem_filter, oeisA386705Literal, Literal,
    oeisA386705Bits, bits, matched_eq]

private theorem sum_eq (n : ℕ) : oeisA386705Sum n = a n := by
  unfold oeisA386705Sum a
  rw [row_eq]

theorem wishpool_solution : wishpool_target_prop := by
  simpa only [wishpool_target_prop, FullClaim, sum_eq] using full_claim
