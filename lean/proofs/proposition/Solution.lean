-- trureturing-ref: 837f9c718ae0607cf45876459311ba4677717d22
import Target
import D5.S3.FiniteGroups.CayleyTables.ChernevCayleyOrder25

theorem wishpool_solution : wishpool_target_prop := by
  let sizes : Set ℕ :=
    {k | ∃ P : ChernevCayley.Filling 25, ChernevCayley.Identifies P ∧ P.cells.card = k}
  have hMinimum : sInf sizes = 3 := ChernevCayley.a_order25
  have hSizes : ChernevOrder25.identifyingSizes = sizes := by
    apply Set.ext
    intro k
    change
      (∃ cells : Finset ChernevOrder25.Cell,
        ChernevOrder25.IsFunctional cells ∧ ChernevOrder25.Identifies cells ∧ cells.card = k) ↔
      (∃ P : ChernevCayley.Filling 25, ChernevCayley.Identifies P ∧ P.cells.card = k)
    constructor
    · rintro ⟨cells, hFunctional, hIdentifies, hCard⟩
      let P : ChernevCayley.Filling 25 :=
        ⟨cells, fun {i j k l} hi hj => hFunctional i j k l hi hj⟩
      exact ⟨P, hIdentifies, hCard⟩
    · rintro ⟨P, hIdentifies, hCard⟩
      exact ⟨P.cells, fun _ _ _ _ hi hj => P.functional hi hj, hIdentifies, hCard⟩
  have hNonempty : sizes.Nonempty := Nat.nonempty_of_sInf_eq_succ (k := 2) hMinimum
  change IsLeast ChernevOrder25.identifyingSizes 3
  rw [hSizes, ← hMinimum]
  refine ⟨Nat.sInf_mem hNonempty, ?_⟩
  intro k hk
  exact Nat.sInf_le hk
