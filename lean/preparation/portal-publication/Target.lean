import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (L : ℕ) (hL : 0 < L), Even L →
      let site : Fin L → ℕ → Fin L :=
        fun j k => ⟨(j.val + k) % L, Nat.mod_lt _ hL⟩
      let Config := {s : Fin L → Bool // ∀ j, s j = true → s (site j 1) = false}
      letI : Fintype Config := Fintype.ofFinite Config
      let Vec := Config → ℂ
      let triple : Config → Fin L → Bool × Bool × Bool :=
        fun s j => (s.val (site j 1), s.val (site j 2), s.val (site j 3))
      let flips : Fin L → Config → Config → Prop :=
        fun j s t =>
          s.val j = false ∧ t.val j = false ∧
          s.val (site j 4) = false ∧ t.val (site j 4) = false ∧
          ((triple s j = (true, false, true) ∧ triple t j = (false, true, false)) ∨
           (triple s j = (false, true, false) ∧ triple t j = (true, false, true))) ∧
          ∀ i : Fin L, i ≠ site j 1 → i ≠ site j 2 → i ≠ site j 3 → s.val i = t.val i
      let H : Vec → Vec :=
        fun ψ t =>
          Finset.sum (Finset.univ : Finset (Fin L)) fun j =>
            Finset.sum (Finset.univ : Finset Config) fun s =>
              if flips j s t then ψ s else 0
      let separated : Finset (Fin L) → Prop :=
        fun centers => centers.card ≤ L / 5 ∧
          ∀ a ∈ centers, ∀ b ∈ centers, a ≠ b →
            5 ≤ (if a.val < b.val then b.val - a.val else L + b.val - a.val)
      let upSpins : Finset (Fin L) → Finset (Fin L) → Fin L → Bool :=
        fun centers middle i =>
          decide (i ∈ middle ∨ ∃ j ∈ centers, j ∉ middle ∧
            (i = site j (L - 1) ∨ i = site j 1))
      let bubble : Finset (Fin L) → Finset (Fin L) → Vec :=
        fun centers plus s =>
          Finset.sum centers.powerset fun middle =>
            if s.val = upSpins centers middle then
              (-1 : ℂ) ^ (middle \ plus).card
            else 0
      let bound : ℤ := ((L / 5 : ℕ) : ℤ)
      ∀ E : ℤ, (E = bound ∨ E = -bound) →
        let bubbles : Set Vec := {ψ | ∃ centers plus : Finset (Fin L),
          separated centers ∧ plus ⊆ centers ∧
          2 * (plus.card : ℤ) - (centers.card : ℤ) = E ∧ ψ = bubble centers plus}
        {ψ : Vec | H ψ = (E : ℂ) • ψ} = (Submodule.span ℂ bubbles : Set Vec)
