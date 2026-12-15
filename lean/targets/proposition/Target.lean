import Mathlib

def wishpool_target_prop : Prop :=
  let Vertex := Bool ⊕ (Fin 23 ⊕ Fin 23)
  let isTreeEdge : Vertex → Vertex → Prop := fun u v =>
    match u, v with
    | .inl b, .inl d => b ≠ d
    | .inl b, .inr (.inl _) | .inr (.inl _), .inl b => b = false
    | .inl b, .inr (.inr _) | .inr (.inr _), .inl b => b = true
    | .inr _, .inr _ => False
  ∀ χ : SimpleGraph.TopEdgeLabeling (Fin 48) (Fin 3),
    ∃ (omitted : Fin 3) (copy : Vertex ≃ Fin 48),
      ∀ u v : Vertex, isTreeEdge u v → ((χ.labelGraph omitted)ᶜ).Adj (copy u) (copy v)
