import PriceAll
namespace GridCost

def aligned (p q r : Pt) : Prop :=
    ((q.1 : Int)-p.1)*((r.2 : Int)-p.2) =
    ((q.2 : Int)-p.2)*((r.1 : Int)-p.1)
def proper (S : List Pt) : Prop :=
  ∀ p ∈ S, ∀ q ∈ S, ∀ r ∈ S, p ≠ q → p ≠ r → q ≠ r → ¬ aligned p q r

theorem two_on_line {S : List Pt} (nd : S.Nodup) (ok : proper S) (key : Pt → Nat)
    (straight : ∀ p ∈ S, ∀ q ∈ S, ∀ r ∈ S, key p = key q → key p = key r → aligned p q r)
    (i : Nat) : mult S key i ≤ 2 := by
  let h := fun p => decide (key p = i)
  have m : ∀ x ∈ S.filter h, x ∈ S ∧ key x = i := by
    intro x hx
    simpa only [List.mem_filter, h, decide_eq_true_eq] using hx
  have d : (S.filter h).Nodup := nd.filter h
  change (S.filter h).length ≤ 2
  generalize S.filter h = l at m d ⊢
  match (generalizing := true) l with
  | [] | [_] | [_,_] => simp
  | p::q::r::w =>
    have a := m p (by simp)
    have b := m q (by simp)
    have c := m r (by simp)
    simp only [List.nodup_cons, List.mem_cons, not_or] at d
    exact False.elim (ok p a.1 q b.1 r c.1 d.1.1 d.1.2.1 d.2.1.1
        (straight p a.1 q b.1 r c.1 (a.2.trans b.2.symm) (a.2.trans c.2.symm)))

theorem directional_caps {S : List Pt} (nd : S.Nodup) (ok : proper S) (h : inGrid S) :
    (∀ i, mult S X i ≤ 2) ∧ (∀ i, mult S Y i ≤ 2) ∧
    (∀ i, mult S up i ≤ 2) ∧ (∀ i, mult S down i ≤ 2) := by
  refine ⟨two_on_line nd ok X ?_, two_on_line nd ok Y ?_,
          two_on_line nd ok up ?_, two_on_line nd ok down ?_⟩
  · intro p _ q _ r _ a b
    unfold X at a b
    simp [aligned,← a,← b]
  · intro p _ q _ r _ a b
    unfold Y at a b
    simp [aligned,← a,← b]
  · intro p _ q _ r _ a b
    unfold up at a b
    have x : (q.1 : Int) - p.1 = -((q.2 : Int) - p.2) := by omega
    have y : (r.1 : Int) - p.1 = -((r.2 : Int) - p.2) := by omega
    simp only [aligned, x, y,Int.neg_mul,Int.mul_neg]
  · intro p hp q hq r hr a b
    unfold down at a b
    have u := (h p hp).right
    have v := (h q hq).right
    have w := (h r hr).right
    unfold Y at u v w
    have x : (q.1 : Int) - p.1 = (q.2 : Int) - p.2 := by omega
    have y : (r.1 : Int) - p.1 = (r.2 : Int) - p.2 := by omega
    simp only [aligned,x,y]

theorem bound_100 (S : List Pt) (nd : S.Nodup) (h : inGrid S) (ok : proper S) :
    1000000000 * nSolitary S + S.length * 1638564510 ≤ 431320586272 := by
  obtain ⟨u,v,w,z⟩ := directional_caps nd ok h
  exact payment S h u v w z

theorem at_most_103 (S : List Pt) (nd : S.Nodup) (h : inGrid S) (ok : proper S)
    (full : S.length = 200) : nSolitary S ≤ 103 := by
  have hh := bound_100 S nd h ok
  omega

#print axioms bound_100
#print axioms at_most_103
end GridCost
