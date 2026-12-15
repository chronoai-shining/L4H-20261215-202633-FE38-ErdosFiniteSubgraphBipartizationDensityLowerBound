import Target
import Erdos111.FinalAssembly

open scoped Cardinal

universe u_1

theorem wishpool_solution : wishpool_target_prop.{u_1} := by
  classical
  intro V G hchromatic c
  by_contra! hfinite
  have hbound (H : G.Subgraph) (hH : H.verts.Finite) :
      (erdos111BipartizationNumber H : ℝ) ≤ c * H.verts.ncard := by
    by_cases hcard : H.verts.ncard = 0
    · have hv : H.verts = ∅ := (Set.ncard_eq_zero hH).mp hcard
      have hzero : erdos111BipartizationNumber H = 0 := by
        apply Nat.eq_zero_of_le_zero
        apply Nat.sInf_le
        refine ⟨∅, Set.empty_subset _, by simp, ?_⟩
        refine ⟨SimpleGraph.Coloring.mk (fun _ => (0 : Fin 2)) (fun {a b} _ _ => ?_)⟩
        exact (by simpa [hv] using a.property : False).elim
      simp [hzero, hcard]
    · exact hfinite H.verts.ncard (Nat.pos_of_ne_zero hcard) H hH rfl
  obtain ⟨coloring⟩ := Erdos111.countably_colorable_of_linear_proved G c hbound
  let lifted : G.Coloring (ULift.{u_1} ℕ) :=
    SimpleGraph.Coloring.mk (fun v => ULift.up (coloring v))
      (fun hAdj hEq => coloring.valid hAdj (congrArg ULift.down hEq))
  have hcard : erdos111ChromaticCardinal G ≤ ℵ₀ :=
    csInf_le' ⟨ULift.{u_1} ℕ, by simp, ⟨lifted⟩⟩
  exact (not_lt_of_ge (hchromatic.trans hcard)) Cardinal.aleph0_lt_aleph_one
