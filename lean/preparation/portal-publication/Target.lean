import Mathlib

/-!
The order-15 equality question of Yu-Chia Lin, arXiv:2612.05310v1, §11.
An edge is an increasing pair from the entire 15-element vertex set.
-/

def LinOrder15.ends (e : Fin 15 × Fin 15) : Finset (Fin 15) :=
  {e.1, e.2}

/-- An attainable positive span uses a nonempty finite simple graph.
The spectrum of an isolated vertex is allowed to be empty. -/
def LinOrder15.Attainable (w : ℕ) : Prop :=
  0 < w ∧
  ∃ (edges : Finset (Fin 15 × Fin 15)) (color : Fin 15 × Fin 15 → ℕ)
    (first stop : Fin 15 → ℕ),
    (∀ e ∈ edges, e.1 < e.2) ∧
    (∀ e ∈ edges, 1 ≤ color e ∧ color e ≤ w) ∧
    (∀ e ∈ edges, ∀ f ∈ edges, ∀ v ∈ LinOrder15.ends e,
      v ∈ LinOrder15.ends f → color e = color f → e = f) ∧
    (∀ t : ℕ, 1 ≤ t → t ≤ w → ∃ e ∈ edges, color e = t) ∧
    (∀ v : Fin 15, ∀ t : ℕ,
      (∃ e ∈ edges, color e = t ∧ v ∈ LinOrder15.ends e) ↔
        first v ≤ t ∧ t < stop v)

/-- By Lemma 3.6, D(15) = 4 + 1, so this is W*(15). -/
def LinOrder15.wStar : ℕ := 2 * 15 - 2 - (4 + 1)

/-- M(15) = W*(15), with attainment and maximality both required. -/
def wishpool_target_prop : Prop :=
  IsGreatest {w : ℕ | LinOrder15.Attainable w} LinOrder15.wStar
