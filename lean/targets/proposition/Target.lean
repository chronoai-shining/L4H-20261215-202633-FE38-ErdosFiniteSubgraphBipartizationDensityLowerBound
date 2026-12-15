import Mathlib

-- SPDX-License-Identifier: Apache-2.0
-- Definitions adapted from Plasma AI, plasma-ai/erdos-111 at
-- a65c9f85709061da48af73dd3d4d1ed93c79d2aa, Challenge.lean.

open scoped Cardinal

universe u

/-- The minimum number of edges to delete from a finite subgraph to make it bipartite. -/
noncomputable def erdos111BipartizationNumber {V : Type*} {G : SimpleGraph V}
    (H : G.Subgraph) : ℕ :=
  sInf {k : ℕ | ∃ D ⊆ H.edgeSet, D.ncard = k ∧ (H.deleteEdges D).coe.IsBipartite}

/-- The least cardinality of a color type that admits a proper coloring. -/
noncomputable def erdos111ChromaticCardinal {V : Type u} (G : SimpleGraph V) : Cardinal.{u} :=
  sInf {κ : Cardinal.{u} | ∃ α : Type u, Cardinal.mk α = κ ∧ Nonempty (G.Coloring α)}

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (G : SimpleGraph V), ℵ₁ ≤ erdos111ChromaticCardinal G →
    ∀ c : ℝ, ∃ m : ℕ, 0 < m ∧ ∃ H : G.Subgraph, H.verts.Finite ∧ H.verts.ncard = m ∧
      c * (m : ℝ) < (erdos111BipartizationNumber H : ℝ)
