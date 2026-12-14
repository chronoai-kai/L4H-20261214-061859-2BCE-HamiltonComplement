import Mathlib

open SimpleGraph

def spanningCycle {V : Type} [DecidableEq V] (G : SimpleGraph V) : Prop :=
  ∃ v, ∃ p : G.Walk v v, p.IsHamiltonianCycle ∧ ∀ e ∈ G.edgeSet, e ∈ p.edges

def perfectEdgeMatching {V : Type} (M : Set (Sym2 V)) : Prop :=
  ∀ v : V, ∃! e, e ∈ M ∧ v ∈ e

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)), 4 ≤ n →
    (∀ v, (G.neighborSet v).ncard = 3) →
    ∀ M : Set (Sym2 (Fin n)), M ⊆ G.edgeSet →
      (spanningCycle (G.deleteEdges M) ↔
        perfectEdgeMatching M ∧ (G.deleteEdges M).Connected)
