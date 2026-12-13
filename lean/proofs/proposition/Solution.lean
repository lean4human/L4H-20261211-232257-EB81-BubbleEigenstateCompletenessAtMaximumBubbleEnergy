import Target

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h2 := h 2 (by decide) (by decide)
  have h0 := h2 0 (by decide)
  have hmem := (Set.ext_iff.mp h0 (fun _ => (1 : ℂ))).mp (by
    classical
    simp only [Set.mem_ofPred_eq, Int.cast_zero, zero_smul]
    funext t
    simp only [Pi.zero_apply]
    apply Finset.sum_eq_zero
    intro j _
    apply Finset.sum_eq_zero
    intro s _
    split_ifs with hf
    · rcases hf with ⟨hsj, htj, _, _, hp, _⟩
      fin_cases j <;> simp_all
    · rfl)
  let site : Fin 2 → ℕ → Fin 2 :=
    fun j k => ⟨(j.val + k) % 2, Nat.mod_lt _ (by decide)⟩
  let Config := {s : Fin 2 → Bool // ∀ j, s j = true → s (site j 1) = false}
  let c : Config := ⟨fun i => decide (i = 0), by decide⟩
  have hc : (fun _ : Config => (1 : ℂ)) c = 0 := by
    refine Submodule.span_induction (p := fun φ _ => φ c = 0) ?_ ?_ ?_ ?_ hmem
    · intro φ hφ
      rcases hφ with ⟨centers, plus, hsep, hplus, _, rfl⟩
      have hcard : centers.card = 0 := Nat.eq_zero_of_le_zero (by simpa using hsep.1)
      have he : centers = ∅ := Finset.card_eq_zero.mp hcard
      subst centers
      have hp : plus = ∅ := by simpa using hplus
      subst plus
      simp [c]
      intro heq
      have hbit := congrArg (fun f : Fin 2 → Bool => f 0) heq
      simp at hbit
    · simp
    · intro φ θ _ _ ihφ ihθ
      simp [Pi.add_apply, ihφ, ihθ]
    · intro a φ _ ihφ
      simp [Pi.smul_apply, ihφ]
  norm_num at hc
