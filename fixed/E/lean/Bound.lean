import Blockage
import Upper
theorem bound {n : Nat} (lo : 100 ≤ n) (up : n ≤ 127)
    {s : List Pt} (g : Good n s) : (s ++ core).length ≤ 188 + cap n := by
  have b := upperUsing coverage lo up g
  rw [List.length_append,core_size]
  omega
#print axioms bound
