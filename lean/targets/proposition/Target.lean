import Mathlib

open Matrix
open scoped Kronecker MatrixOrder Matrix.Norms.L2Operator BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ (alpha : ℝ) (n1 n2 : ℕ)
    (s1 : Fin 2 → Matrix (Fin n1) (Fin n1) ℂ)
    (s2 : Fin 2 → Matrix (Fin n2) (Fin n2) ℂ),
    2 < alpha → alpha < 3 →
    (∀ x, (s1 x).PosSemidef ∧ trace (s1 x) = 1) →
    (∀ x, (s2 x).PosSemidef ∧ trace (s2 x) = 1) →
    let condRenyiDown {b : Type} [Fintype b] [DecidableEq b]
        (rho : Matrix (Fin 2 × b) (Fin 2 × b) ℂ) : ℝ :=
      let marginal : Matrix b b ℂ :=
        fun j k => ∑ x : Fin 2, rho (x, j) (x, k)
      let sandwich := (1 : Matrix (Fin 2) (Fin 2) ℂ) ⊗ₖ
        (marginal ^ ((1 - alpha) / (2 * alpha)))
      (1 / (1 - alpha)) * Real.log
        (RCLike.re (trace ((sandwich * rho * sandwich) ^ alpha)))
    let cqState {b : Type} [DecidableEq b]
        (s : Fin 2 → Matrix b b ℂ) : Matrix (Fin 2 × b) (Fin 2 × b) ℂ :=
      (1 / 2 : ℂ) • (single 0 0 1 ⊗ₖ s 0) +
        (1 / 2 : ℂ) • (single 1 1 1 ⊗ₖ s 1)
    let xorState : Matrix (Fin 2 × (Fin n1 × Fin n2)) (Fin 2 × (Fin n1 × Fin n2)) ℂ :=
      ∑ x1 : Fin 2, ∑ x2 : Fin 2, (1 / 4 : ℂ) •
        (single (x1 + x2) (x1 + x2) 1 ⊗ₖ (s1 x1 ⊗ₖ s2 x2))
    let H1 := condRenyiDown (cqState s1)
    let H2 := condRenyiDown (cqState s2)
    let Hout := condRenyiDown xorState
    let K1 := Real.exp ((1 - alpha) * H1)
    let K2 := Real.exp ((1 - alpha) * H2)
    let delta := (2 : ℝ) ^ (1 - alpha)
    (1 / (1 - alpha)) * Real.log
      (delta + (K1 - delta) * (K2 - delta) / (1 - delta)) ≤ Hout
