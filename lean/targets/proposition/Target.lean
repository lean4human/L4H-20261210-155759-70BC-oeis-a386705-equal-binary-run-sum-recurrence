import Mathlib

open scoped BigOperators

def oeisA386705Bits (m : ℕ) : List ℕ := (Nat.digits 2 m).reverse

def oeisA386705Matched : List (List ℕ) → Prop
  | [] => True
  | o :: z :: rest => (∀ d ∈ o, d = 1) ∧ (∀ d ∈ z, d = 0) ∧
      o.length = z.length ∧ oeisA386705Matched rest
  | [_] => False

def oeisA386705Literal (n m : ℕ) : Prop :=
  0 < m ∧ Even m ∧ (oeisA386705Bits m).length = 2 * n ∧
    oeisA386705Matched ((oeisA386705Bits m).splitBy (· == ·))

noncomputable instance (n m : ℕ) : Decidable (oeisA386705Literal n m) := Classical.propDecidable _

noncomputable def oeisA386705Row (n : ℕ) : Finset ℕ :=
  (Finset.range (2 ^ (2 * n))).filter (oeisA386705Literal n)

noncomputable def oeisA386705Sum (n : ℕ) : ℤ := ∑ m ∈ oeisA386705Row n, (m : ℤ)

def wishpool_target_prop : Prop :=
  oeisA386705Sum 1 = 2 ∧ oeisA386705Sum 2 = 22 ∧ oeisA386705Sum 3 = 192 ∧
    ∀ n : ℕ, 4 ≤ n →
      oeisA386705Sum n = 12 * oeisA386705Sum (n - 1) - 36 * oeisA386705Sum (n - 2) +
        32 * oeisA386705Sum (n - 3)
