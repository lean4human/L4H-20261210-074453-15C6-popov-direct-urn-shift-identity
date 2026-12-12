-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Invariants.PopovDirectUrnShift

theorem wishpool_solution : wishpool_target_prop := by
  intro m n hm
  refine ⟨?_, ?_, ?_⟩
  · intro r
    refine ⟨PopovUrnShift.wordShift (m := m) (n := n) (r := r) hm, ?_, ?_⟩
    · intro w
      rfl
    · intro d
      rfl
  · intro k hk
    let e := PopovUrnShift.fiberEquivWord
      (A := m + n) (m := m) (t := m + n) (k := k) hm (le_refl (m + n))
    have h : IsEmpty (PopovUrnShift.U m (n + m) k) :=
      PopovUrnShift.below_first_urn (n := n) hm hk
    exact ⟨fun w => h.false
      (Eq.mp (congrArg (fun t => PopovUrnShift.U m t k) (Nat.add_comm m n)) (e.symm w))⟩
  · intro k
    exact PopovUrnShift.shift_7_2 hm n k
