import Mathlib

def wishpool_m_stirling (m : ℕ) : ℕ → ℕ → ℕ
  | 0, k => if k = 0 then 1 else 0
  | t + 1, 0 => 0
  | t + 1, k + 1 =>
      m * ((k + 1) / m) * wishpool_m_stirling m t (k + 1)
        + wishpool_m_stirling m t k

def wishpool_signed (m t : ℕ) (k : ℤ) : ℕ :=
  if k < 0 then 0 else wishpool_m_stirling m t k.toNat

def wishpool_target_prop : Prop :=
  ∀ (m n k : ℕ), 0 < m →
    wishpool_signed m (n + m) (k : ℤ) =
      Finset.sum (Finset.range (n + 1)) (fun j =>
        Nat.choose n j * m ^ (n - j) *
          wishpool_signed m j ((k : ℤ) - m))
