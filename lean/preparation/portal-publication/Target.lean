import Mathlib

/-- The least order of a triangle-free graph with chromatic number exactly `k`. -/
noncomputable def erdos1013MinOrder (k : ℕ) : ℕ :=
  sInf {n : ℕ | ∃ G : SimpleGraph (Fin n), G.CliqueFree 3 ∧ G.chromaticNumber = k}

noncomputable def wishpool_target_prop : Prop :=
  Filter.Tendsto
    (fun k : ℕ => (erdos1013MinOrder (k + 1) : ℝ) / (erdos1013MinOrder k : ℝ))
    Filter.atTop (nhds (1 : ℝ))
