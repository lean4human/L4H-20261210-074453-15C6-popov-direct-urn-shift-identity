import Mathlib

open scoped BigOperators

/- The first-use word model and the two maps are adapted from TrureTuring,
   PopovUrnNormalization.lean and PopovDirectUrnShift.lean, at
   1161e97e2525bf5f234321685d4420c8c52f30a4. -/

def popovShiftUsed {t : ℕ} {α : Type} [DecidableEq α] (x : Fin t → α) : Finset α :=
  Finset.univ.image x

def popovShiftThreshold (m p : ℕ) : ℕ := m * (p / m)

def popovShiftMove (m p a : ℕ) : Prop := a = p ∨ a < popovShiftThreshold m p

/-- The next rank is fresh or belongs to a full urn in the preceding prefix. -/
def popovShiftLegal (m : ℕ) : {t : ℕ} → (Fin t → ℕ) → Prop
  | 0, _ => True
  | t + 1, x =>
      let prev : Fin t → ℕ := fun i => x (Fin.castSucc i)
      popovShiftLegal m prev ∧
        popovShiftMove m (popovShiftUsed prev).card (x (Fin.last t))

abbrev PopovShiftWord (m t : ℕ) := {x : Fin t → ℕ // popovShiftLegal m x}

abbrev PopovShiftWordFiber (m t k : ℕ) :=
  {w : PopovShiftWord m t // (popovShiftUsed w.val).card = k}

def popovShiftSelectedOrder {n : ℕ} (J : Finset (Fin n)) : Fin J.card ≃o J :=
  J.orderIsoOfFin rfl

abbrev PopovShiftColors (m n : ℕ) (J : Finset (Fin n)) := {i : Fin n // i ∉ J} → Fin m

abbrev PopovShiftTailData (m n : ℕ) :=
  Σ J : Finset (Fin n), PopovShiftColors m n J × (Fin J.card → ℕ)

abbrev PopovShiftPayload (m n r : ℕ) :=
  Σ J : Finset (Fin n), PopovShiftColors m n J × PopovShiftWordFiber m J.card r

def popovShiftPayloadData {m n r : ℕ} (d : PopovShiftPayload m n r) : PopovShiftTailData m n :=
  ⟨d.1, d.2.1, d.2.2.val.val⟩

def popovShiftSplit {m n : ℕ} (x : Fin (m + n) → ℕ) : PopovShiftTailData m n :=
  let J := Finset.univ.filter (fun i : Fin n => m ≤ x (Fin.natAdd m i))
  ⟨J, (fun i => ⟨x (Fin.natAdd m i.val), by simpa [J] using i.property⟩),
    (fun j => x (Fin.natAdd m ((popovShiftSelectedOrder J) j).val) - m)⟩

def popovShiftAssemble {m n : ℕ} (d : PopovShiftTailData m n) : Fin (m + n) → ℕ :=
  Fin.addCases (fun i : Fin m => i.val) (fun i : Fin n =>
    if hi : i ∈ d.1 then m + d.2.2 ((popovShiftSelectedOrder d.1).symm ⟨i, hi⟩)
    else (d.2.1 ⟨i, hi⟩).val)

def popovShiftStirling (m : ℕ) : ℕ → ℕ → ℕ
  | 0, k => if k = 0 then 1 else 0
  | _ + 1, 0 => 0
  | t + 1, k + 1 => popovShiftThreshold m (k + 1) * popovShiftStirling m t (k + 1) +
      popovShiftStirling m t k

def popovShiftS (m t : ℕ) (k : ℤ) : ℕ :=
  if k < 0 then 0 else popovShiftStirling m t k.toNat

/-- Problem 9.1 uses chronological deletion and reinsertion on occupied-count fibers. -/
def wishpool_target_prop : Prop :=
  ∀ (m n : ℕ), 0 < m →
    (∀ r : ℕ, ∃ e : PopovShiftWordFiber m (m + n) (m + r) ≃ PopovShiftPayload m n r,
      (∀ w, popovShiftPayloadData (e w) = popovShiftSplit w.val.val) ∧
      (∀ d, (e.symm d).val.val = popovShiftAssemble (popovShiftPayloadData d))) ∧
    (∀ k : ℕ, k < m → IsEmpty (PopovShiftWordFiber m (m + n) k)) ∧
    (∀ k : ℕ, popovShiftS m (n + m) k =
      ∑ j ∈ Finset.range (n + 1), n.choose j * m ^ (n - j) * popovShiftS m j ((k : ℤ) - m))
