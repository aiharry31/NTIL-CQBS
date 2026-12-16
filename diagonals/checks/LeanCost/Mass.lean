import Std
namespace GridCost
variable {α : Type}

def mass : List α → (α → Nat) → Nat
  | [], _ => 0
  | z::l, v => v z + mass l v

theorem point_le (l : List α) (v w : α → Nat)
    (h : ∀ x ∈ l, v x ≤ w x) : mass l v ≤ mass l w := by
  induction l with
  | nil => exact Nat.le_refl 0
  | cons z l ih =>
    exact Nat.add_le_add (h z (by simp)) (ih (fun x hx => h x (by simp [hx])))

theorem mass_plus (l : List α) (v w : α → Nat) :
    mass l (fun x => v x + w x) = mass l v + mass l w := by
  induction l with
  | nil => rfl
  | cons z l ih => simp only [mass, ih]; omega

theorem mass_scale (l : List α) (c : Nat) (v : α → Nat) :
    mass l (fun x => c * v x) = c * mass l v := by
  induction l with
  | nil => simp [mass]
  | cons z l ih => simp only [mass, ih, Nat.mul_add]

theorem mass_const (l : List α) (c : Nat) :
    mass l (fun _ => c) = l.length * c := by
  induction l with
  | nil => simp [mass]
  | cons z l ih => simp only [mass, ih, List.length_cons, Nat.succ_mul]; omega

def mult (S : List α) (key : α → Nat) (i : Nat) : Nat :=
  (S.filter (fun p => decide (key p = i))).length

theorem unit_mass (L : List Nat) (nd : L.Nodup) (i : Nat) (b : Nat → Nat) :
    mass L (fun j => if i = j then b j else 0) = if i ∈ L then b i else 0 := by
  induction L with
  | nil => simp [mass]
  | cons z l ih =>
    obtain ⟨h,g⟩ := List.nodup_cons.mp nd
    by_cases e : i = z
    · subst i; simp [mass, ih g, h]
    · simp [mass, ih g, e]

theorem by_key (S : List α) (key : α → Nat) (L : List Nat) (nd : L.Nodup)
    (cover : ∀ p ∈ S, key p ∈ L) (b : Nat → Nat) :
    mass S (fun p => b (key p)) = mass L (fun j => mult S key j * b j) := by
  induction S with
  | nil =>
    have p : (fun j => mult ([] : List α) key j * b j) = (fun _ => 0) := by
      funext i; simp [mult]
    rw [p,mass_const]; simp [mass]
  | cons z S ih =>
    have p : (fun j => mult (z::S) key j * b j) =
        (fun j => (if key z = j then b j else 0) + mult S key j * b j) := by
      funext j
      by_cases e : key z = j
      · simp [mult,e,Nat.add_mul,Nat.add_comm]
      · simp [mult,e]
    have m := cover z (by simp)
    rw [mass,ih (fun x hx => cover x (by simp [hx])),p,mass_plus,unit_mass L nd]
    simp only [m, ↓reduceIte]

def factor (doubled : Bool) (k : Nat) : Nat :=
  if doubled = true ∧ k = 1 then 2 else 1

def bill (S : List α) (key : α → Nat) (b : Nat → Nat) (e : Bool) (x : α) : Nat :=
  factor e (mult S key (key x)) * b (key x)

theorem budget (S : List α) (key : α → Nat) (m : Nat)
    (cover : ∀ p ∈ S, key p < m) (cap : ∀ j, mult S key j ≤ 2)
    (b : Nat → Nat) (e : Bool) :
    mass S (bill S key b e) ≤ 2 * mass (List.range m) b := by
  let v : Nat → Nat := fun j => factor e (mult S key j) * b j
  have h : ∀ p ∈ S, key p ∈ List.range m := fun p hp => List.mem_range.mpr (cover p hp)
  change mass S (fun p => v (key p)) ≤ _
  rw [by_key S key _ List.nodup_range h v, ← mass_scale]
  apply point_le
  intro j _
  have f : mult S key j * factor e (mult S key j) ≤ 2 := by
    have := cap j
    unfold factor
    split <;> omega
  simpa only [v, Nat.mul_assoc] using Nat.mul_le_mul_right (b j) f

#print axioms budget
end GridCost
