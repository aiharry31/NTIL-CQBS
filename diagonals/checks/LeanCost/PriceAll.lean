import Mass
import BoardPrice
namespace GridCost

abbrev Pt := Nat × Nat
def X (p : Pt) := p.1
def Y (p : Pt) := p.2
def up (p : Pt) := p.1 + p.2
def down (p : Pt) := p.1 + 99 - p.2
def inGrid (S : List Pt) := ∀ p ∈ S, X p < 100 ∧ Y p < 100
def solitary (S : List Pt) (p : Pt) : Nat :=
  if mult S up (up p) = 1 ∧ mult S down (down p) = 1 then 1 else 0
def nSolitary (S : List Pt) := mass S (solitary S)

theorem price_at (S : List Pt) (p : Pt) (hp : X p < 100 ∧ Y p < 100) :
    D * solitary S p + debt ≤ bill S X f false p + bill S Y f false p +
           (bill S up g true p + bill S down g true p) := by
  have h := cell_ineq p.1 p.2 hp.left hp.right
  have r0 (k : Nat) : factor false k = 1 := by simp [factor]
  by_cases e : mult S up (up p) = 1 ∧ mult S down (down p) = 1
  · have u : factor true (mult S up (up p)) = 2 := by simp [factor,e.1]
    have v : factor true (mult S down (down p)) = 2 := by simp [factor,e.2]
    have he : solitary S p = 1 := by simp [solitary,e.1,e.2]
    simp only [he,bill,r0,u,v,Nat.mul_one,Nat.one_mul]
    simpa only [X,Y,up,down,Nat.mul_add] using h.right
  · have ge (k : Nat) : 1 ≤ factor true k := by unfold factor; split <;> decide
    have a := Nat.mul_le_mul_right (g (up p)) (ge (mult S up (up p)))
    have b := Nat.mul_le_mul_right (g (down p)) (ge (mult S down (down p)))
    simp only [solitary,e,↓reduceIte,bill,r0,Nat.mul_zero,Nat.zero_add,Nat.one_mul]
    simp only [Nat.one_mul] at a b
    exact Nat.le_trans h.left (Nat.add_le_add_left (Nat.add_le_add a b) _)

set_option maxRecDepth 8192
set_option maxHeartbeats 10000000
theorem exact_cost : 4 * (mass (List.range 100) f + mass (List.range 199) g) = ceiling := by
  decide +kernel

theorem payment (S : List Pt) (h : inGrid S)
    (hr : ∀ i, mult S X i ≤ 2) (hc : ∀ i, mult S Y i ≤ 2)
    (ha : ∀ i, mult S up i ≤ 2) (hb : ∀ i, mult S down i ≤ 2) :
    D * nSolitary S + S.length * debt ≤ ceiling := by
  have x := budget S X 100 (fun p hp => (h p hp).1) hr f false
  have y := budget S Y 100 (fun p hp => (h p hp).2) hc f false
  have a := budget S up 199 (fun p hp => by
    obtain ⟨q,t⟩ := h p hp; unfold X at q; unfold Y at t; unfold up; omega) ha g true
  have b := budget S down 199 (fun p hp => by
    have t := (h p hp).1; unfold X at t; unfold down; omega) hb g true
  have lo := point_le S (fun p => D * solitary S p + debt)
     (fun p => bill S X f false p + bill S Y f false p +
       (bill S up g true p + bill S down g true p)) (fun p hp => price_at S p (h p hp))
  rw [mass_plus,mass_scale,mass_const,mass_plus,mass_plus,mass_plus] at lo
  have t := exact_cost
  unfold nSolitary
  omega

theorem full_bound (S : List Pt) (h : inGrid S) (full : S.length = 200)
    (hr : ∀ i, mult S X i ≤ 2) (hc : ∀ i, mult S Y i ≤ 2)
    (ha : ∀ i, mult S up i ≤ 2) (hb : ∀ i, mult S down i ≤ 2) :
    nSolitary S ≤ 103 := by
  have hh := payment S h hr hc ha hb
  unfold D debt ceiling at hh
  omega

#print axioms full_bound
end GridCost
