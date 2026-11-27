import Mathlib

set_option maxHeartbeats 800000

theorem wilder_all_quadratic_no_complement (a b c : ℤ) (ha : a ≠ 0) :
    ∀ A : Set ℤ, ∃ z : ℤ, ¬ ∃! p : ℤ × ℤ, p.1 ∈ A ∧ (∃ x : ℤ, p.2 = a*x^2+b*x+c) ∧ z = p.1+p.2 := by
  classical
  intro A
  by_contra hn
  push_neg at hn
  let f : ℤ → ℤ := fun x => a*x^2+b*x+c
  let t : ℤ := if b = 0 then 1 else 0
  let M : ℤ := 2*(2*a*t+b)
  have hM : M ≠ 0 := by
    dsimp [M,t]
    split <;> simp_all
  have hd (x : ℤ) : f (t+x) - f (t-x) = M*x := by
    dsimp [f,M]
    ring
  have hinj : Set.InjOn (fun u : ℤ => u % M) A := by
    intro u hu v hv he
    obtain ⟨k,hk⟩ := Int.ModEq.dvd (show u ≡ v [ZMOD M] from he)
    obtain ⟨p,_,hp⟩ := hn (u + f (t+k))
    have h1 := hp (u, f (t+k)) ⟨hu,⟨t+k,rfl⟩,rfl⟩
    have h2 := hp (v, f (t-k)) ⟨hv,⟨t-k,rfl⟩,by
      change u + f (t+k) = v + f (t-k)
      linarith [hd k]⟩
    exact congrArg Prod.fst (h1.trans h2.symm)
  have hfin : A.Finite := by
    apply Set.Finite.of_finite_image (f := fun u : ℤ => u % M)
    · apply (Set.finite_Ico (0 : ℤ) |M|).subset
      rintro _ ⟨x,_,rfl⟩
      exact ⟨Int.emod_nonneg x hM, Int.emod_lt_abs x hM⟩
    · exact hinj
  rcases lt_or_gt_of_ne ha with hneg | hpos
  · obtain ⟨U,hU⟩ := hfin.bddAbove
    obtain ⟨p,⟨hp,⟨x,hx⟩,hz⟩,_⟩ := hn (U+c+b^2+1)
    have h1 := hU hp
    have h2 : a*x^2+b*x+c ≤ c+b^2 := by
      nlinarith [sq_nonneg x, sq_nonneg (2*x-b), mul_nonneg (by omega : (0:ℤ) ≤ -a-1) (sq_nonneg x)]
    linarith
  · obtain ⟨L,hL⟩ := hfin.bddBelow
    obtain ⟨p,⟨hp,⟨x,hx⟩,hz⟩,_⟩ := hn (L+c-b^2-1)
    have h1 := hL hp
    have h2 : c-b^2 ≤ a*x^2+b*x+c := by
      nlinarith [sq_nonneg x, sq_nonneg (2*x+b), mul_nonneg (by omega : (0:ℤ) ≤ a-1) (sq_nonneg x)]
    linarith

#print axioms wilder_all_quadratic_no_complement
