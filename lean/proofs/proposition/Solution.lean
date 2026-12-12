-- trureturing-ref: 2ccee63872e0fdec00da76198d04c3073cf66e36
import Target
import D5.S3.Combinatorics.Graph.Domination.MixedWeightIntersecting

open D5.S3.Combinatorics.Graph.Domination.MixedWeightIntersecting

theorem wishpool_solution : wishpool_target_prop := by
  classical
  intro k c t _hk hc ht hlow _hhigh
  change
    (∃ F, MaximalIntersecting F ∧ familyWeight c t F = mixedValue c t) ∧
      ∀ F, MaximalIntersecting F → mixedValue c t ≤ familyWeight c t F
  obtain ⟨hFamilies, hMinimum, hAttains⟩ := result k c t (le_of_lt hc) ht hlow
  obtain ⟨ell, hell⟩ := hlow
  have hellLow : ell ∈ low t := by simp [low, ground, hell]
  constructor
  · exact ⟨minimizingFamily t ell, hAttains ell hellLow⟩
  · intro F hF
    have hMem : F ∈ maximalFamilies k :=
      Finset.mem_filter.mpr ⟨Finset.mem_powerset.mpr hF.1, hF⟩
    have hBound : independentDomination c t hFamilies ≤ familyWeight c t F :=
      Finset.inf'_le (familyWeight c t) hMem
    simpa only [hMinimum] using hBound
