import Mathlib

def wishpool_target_prop : Prop :=
  let contextVariables : Fin 11 → List (Fin 18) := fun q =>
    match q.val with
    | 0 => [0, 1, 2]
    | 1 => [3, 4, 5]
    | 2 => [6, 7, 8]
    | 3 => [9, 10, 11]
    | 4 => [12, 13, 14]
    | 5 => [15, 16, 17]
    | 6 => [0, 3, 6]
    | 7 => [1, 4, 7]
    | 8 => [10, 13, 16]
    | 9 => [11, 14, 17]
    | _ => [2, 5, 8, 9, 12, 15]
  let Answer := fun q : Fin 11 => Fin (contextVariables q).length → Bool
  let Alice := fun d : ℕ => (q : Fin 11) → Answer q → Fin d → Fin d → ℂ
  let Bob := fun d : ℕ => Fin 18 → Bool → Fin d → Fin d → ℂ
  let identityEntry := fun {d : ℕ} (r s : Fin d) =>
    if r = s then (1 : ℂ) else 0
  let isMeasurement := fun {d : ℕ} {O : Type} [Fintype O]
      (M : O → Fin d → Fin d → ℂ) =>
    (∀ o r s, M o r s = star (M o s r)) ∧
    (∀ o r s, Finset.univ.sum (fun k : Fin d => M o r k * M o k s) = M o r s) ∧
    (∀ o p, o ≠ p → ∀ r s,
      Finset.univ.sum (fun k : Fin d => M o r k * M p k s) = 0) ∧
    (∀ r s, Finset.univ.sum (fun o : O => M o r s) = identityEntry r s)
  let normSq := fun {I J : Type} [Fintype I] [Fintype J] (ψ : I → J → ℂ) =>
    Finset.univ.sum (fun i : I => Finset.univ.sum (fun j : J => Complex.normSq (ψ i j)))
  let actLocally := fun {I J K L : Type} [Fintype I] [Fintype J]
      (U : K → I → ℂ) (V : L → J → ℂ) (ψ : I → J → ℂ) (r : K) (s : L) =>
    Finset.univ.sum (fun i : I =>
      Finset.univ.sum (fun j : J => U r i * V s j * ψ i j))
  let winningWeight := fun {a b : ℕ} (ψ : Fin a → Fin b → ℂ)
      (A : Alice a) (B : Bob b) (q : Fin 11) (k : Fin (contextVariables q).length)
      (x : Answer q) (y : Bool) =>
    let parity := (Finset.univ.sum (fun j : Fin (contextVariables q).length =>
      if x j then (1 : ℕ) else 0)) % 2
    if parity = (if q.val = 10 then 1 else 0) ∧ x k = y then
      normSq (actLocally (A q x) (B ((contextVariables q).get k) y) ψ)
    else 0
  let score := fun {a b : ℕ} (ψ : Fin a → Fin b → ℂ) (A : Alice a) (B : Bob b) =>
    (Finset.univ.sum (fun q : Fin 11 =>
      Finset.univ.sum (fun k : Fin (contextVariables q).length =>
        Finset.univ.sum (fun x : Answer q =>
          Finset.univ.sum (fun y : Bool => winningWeight ψ A B q k x y))))) / 36
  let isIsometry := fun {d : ℕ} {K : Type} [Fintype K] (U : K → Fin d → ℂ) =>
    ∀ r s, Finset.univ.sum (fun k : K => star (U k r) * U k s) = identityEntry r s
  let phi : Fin 4 → Fin 4 → ℂ := fun i j => identityEntry i j / 2
  (∃ (A : Alice 4) (B : Bob 4),
    (∀ q, isMeasurement (A q)) ∧ (∀ j, isMeasurement (B j)) ∧ score phi A B = 1) ∧
  ∃ (threshold : NNReal) (error : NNReal → NNReal),
    Continuous error ∧ error 0 = 0 ∧
    ∀ (ε : NNReal), ε ≤ threshold →
      ∀ (a b : ℕ) (ψ : Fin a → Fin b → ℂ) (A : Alice a) (B : Bob b),
        normSq ψ = 1 →
        (∀ q, isMeasurement (A q)) →
        (∀ j, isMeasurement (B j)) →
        1 - (ε : ℝ) ≤ score ψ A B →
        ∃ (u v : ℕ) (U : Fin 4 × Fin u → Fin a → ℂ)
          (V : Fin 4 × Fin v → Fin b → ℂ) (junk : Fin u → Fin v → ℂ),
          isIsometry U ∧ isIsometry V ∧ normSq junk = 1 ∧
          Real.sqrt (normSq (fun (r : Fin 4 × Fin u) (s : Fin 4 × Fin v) =>
            actLocally U V ψ r s - phi r.1 s.1 * junk r.2 s.2)) ≤ (error ε : ℝ)
