import Mathlib

/-- One shared set of 25 labels indexes rows, columns and products. -/
abbrev ChernevOrder25.Cell := Fin 25 × Fin 25 × Fin 25

/-- Each specified ordered row-column pair has one product label. -/
def ChernevOrder25.IsFunctional (cells : Finset ChernevOrder25.Cell) : Prop :=
  ∀ i j k l : Fin 25, (i, j, k) ∈ cells → (i, j, l) ∈ cells → k = l

/-- A single bijection labels the whole group and respects all specified products. -/
def ChernevOrder25.Realizes (cells : Finset ChernevOrder25.Cell) (G : Type) [Group G] : Prop :=
  ∃ e : Fin 25 ≃ G, ∀ c ∈ cells, e c.1 * e c.2.1 = e c.2.2

/-- A filling identifies a group if it has a realization and all realizations are isomorphic. -/
def ChernevOrder25.Identifies (cells : Finset ChernevOrder25.Cell) : Prop :=
  (∃ (G : Type) (_ : Group G), ChernevOrder25.Realizes cells G) ∧
    ∀ (G H : Type) [Group G] [Group H],
      ChernevOrder25.Realizes cells G → ChernevOrder25.Realizes cells H → Nonempty (G ≃* H)

def ChernevOrder25.identifyingSizes : Set ℕ :=
  {k | ∃ cells : Finset ChernevOrder25.Cell,
    ChernevOrder25.IsFunctional cells ∧ ChernevOrder25.Identifies cells ∧ cells.card = k}

/-- The order-25 case of Chernev and Chernev's first research direction in §6. -/
def wishpool_target_prop : Prop :=
  IsLeast ChernevOrder25.identifyingSizes 3
