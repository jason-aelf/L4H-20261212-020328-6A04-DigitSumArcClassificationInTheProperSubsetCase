import Mathlib

def wishpool_target_prop : Prop :=
  ∀ b n : ℕ, 2 ≤ b → 1 ≤ n →
    let d := Nat.gcd (b - 1) n
    let out : Set ℕ :=
      {u | 0 < u ∧ ∃ N : ℕ, 0 < N ∧ n ∣ N ∧ (Nat.digits b N).sum = u}
    let multiples : Set ℕ := {u | 0 < u ∧ d ∣ u}
    1 < d → out ⊆ multiples → out ≠ multiples →
      let powerResidues := (Finset.range n).image (fun i => b ^ (n + i) % n)
      let residueSums : ℕ → Finset ℕ :=
        Nat.rec (motive := fun _ => Finset ℕ) {0}
          (fun _ sums => sums.biUnion (fun r => powerResidues.image (fun a => (r + a) % n)))
      let threshold := n * (Nat.digits b n).sum
      ∀ u : ℕ, 0 < u → (u ∈ out ↔ d ∣ u ∧ (threshold ≤ u ∨ 0 ∈ residueSums u))
