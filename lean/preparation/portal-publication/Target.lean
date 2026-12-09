import Mathlib.Combinatorics.SimpleGraph.Clique

abbrev MagyarMartinAllOrders.Vertex (n : ℕ) := Fin 3 × Fin n

def MagyarMartinAllOrders.HasTriangleFactor {V : Type*} (G : SimpleGraph V) : Prop :=
  ∃ F : Finset (Finset V), (∀ T ∈ F, G.IsNClique 3 T) ∧
    (∀ v : V, ∃! T, T ∈ F ∧ v ∈ T)

def MagyarMartinAllOrders.HasPartiteDegreeBound {n : ℕ}
    (G : SimpleGraph (MagyarMartinAllOrders.Vertex n)) : Prop := by
  classical
  exact ∀ (v : MagyarMartinAllOrders.Vertex n) (j : Fin 3), v.1 ≠ j →
    2 * n ≤ 3 * (Finset.univ.filter fun w : Fin n => G.Adj v (j, w)).card

def MagyarMartinAllOrders.gammaAdj {t : ℕ}
    (a b : Fin 3 × Fin 3 × Fin t) : Prop :=
  a.1 ≠ b.1 ∧
    ((a.2.1 ≠ b.2.1 ∧ (a.2.1 = 0 ∨ b.2.1 = 0)) ∨
      (a.2.1 = b.2.1 ∧ a.2.1 ≠ 0))

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (MagyarMartinAllOrders.Vertex n)), 0 < n →
    (∀ u v, G.Adj u v → u.1 ≠ v.1) →
    MagyarMartinAllOrders.HasPartiteDegreeBound G →
    MagyarMartinAllOrders.HasTriangleFactor G ∨
      ∃ t : ℕ, n = 3 * t ∧ t % 2 = 1 ∧
        ∃ e : MagyarMartinAllOrders.Vertex n ≃ (Fin 3 × Fin 3 × Fin t),
          ∀ u v, G.Adj u v ↔ MagyarMartinAllOrders.gammaAdj (e u) (e v)
