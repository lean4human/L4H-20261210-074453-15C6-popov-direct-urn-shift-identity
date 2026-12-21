-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.PopovDirectUrnShift

/-- The target's legality predicate agrees with the upstream one, by recursion on length. -/
private theorem PopovBridge.legal_iff (m : ℕ) :
    ∀ {t : ℕ} (x : Fin t → ℕ), popovShiftLegal m x ↔ PopovUrnShift.Legal m x
  | 0, _ => Iff.rfl
  | t + 1, x => by
    rw [popovShiftLegal, PopovUrnShift.Legal]
    exact and_congr (PopovBridge.legal_iff m (t := t) _) Iff.rfl

/-- The target's occupied-count fibers are the upstream ones. -/
private def PopovBridge.fiberEquiv (m t k : ℕ) :
    PopovShiftWordFiber m t k ≃ PopovUrnShift.WordFiber m t k :=
  (Equiv.subtypeEquivRight fun x => PopovBridge.legal_iff m x).subtypeEquiv fun _ => Iff.rfl

/-- The target's payloads are the upstream word payloads. -/
private def PopovBridge.payloadEquiv (m n r : ℕ) :
    PopovShiftPayload m n r ≃ PopovUrnShift.WordPayload m n r :=
  Equiv.sigmaCongrRight fun J =>
    Equiv.prodCongr (Equiv.refl _) (PopovBridge.fiberEquiv m J.card r)

/-- The target's Stirling recursion agrees with the upstream one. -/
private theorem PopovBridge.stirling_eq (m : ℕ) :
    ∀ t k : ℕ, popovShiftStirling m t k = PopovUrnShift.stirling m t k
  | 0, k => by rw [popovShiftStirling, PopovUrnShift.stirling]
  | t + 1, 0 => by rw [popovShiftStirling, PopovUrnShift.stirling]
  | t + 1, k + 1 => by
    rw [popovShiftStirling, PopovUrnShift.stirling, PopovBridge.stirling_eq m t (k + 1),
      PopovBridge.stirling_eq m t k]
    rfl

private theorem PopovBridge.S_eq (m t : ℕ) (k : ℤ) :
    popovShiftS m t k = PopovUrnShift.S m t k := by
  unfold popovShiftS PopovUrnShift.S
  rw [PopovBridge.stirling_eq]

theorem wishpool_solution : wishpool_target_prop := by
  intro m n hm
  refine ⟨?_, ?_, ?_⟩
  · intro r
    refine ⟨(PopovBridge.fiberEquiv m (m + n) (m + r)).trans
      ((PopovUrnShift.wordShift (m := m) (n := n) (r := r) hm).trans
        (PopovBridge.payloadEquiv m n r).symm), ?_, ?_⟩
    · intro w
      rfl
    · intro d
      rfl
  · intro k hk
    have h : IsEmpty (PopovUrnShift.U m (m + n) k) := by
      rw [Nat.add_comm m n]
      exact PopovUrnShift.below_first_urn (n := n) hm hk
    exact ⟨fun w => h.false ((PopovUrnShift.fiberEquivWord (A := m + n) hm
      (le_refl (m + n))).symm (PopovBridge.fiberEquiv m (m + n) k w))⟩
  · intro k
    simp only [PopovBridge.S_eq]
    exact PopovUrnShift.shift_7_2 hm n k
