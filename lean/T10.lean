import Init
set_option genInjectivity false
set_option maxHeartbeats 180000000
set_option maxRecDepth 12000
namespace T10

abbrev Vec := List Int
def rows : List (Vec × Vec × Vec) := [
  ([1, 0, 0, 0, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, 0, 0, 0, 0, 0, 0], [1, 0, 0, 0, -2, 0, 1, 0, 0, -1]),
  ([0, 0, 0, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, 2, 0, 0, 2, 0]),
  ([0, 0, 0, 0, 0, 0, 0, 0, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, 0]),
  ([1, 0, 1, 0, 0, 0, 0, 0, 0, 0], [1, 0, 1, 0, 0, 0, 0, 0, 0, 0], [0, 0, -1, 0, 1, -1, 0, 2, 2, 0]),
  ([1, 0, 0, 0, 0, 0, -1, 0, 0, 0], [1, 0, 0, 0, 0, 0, -1, 0, 0, 0], [0, 0, -1, -1, 0, -1, -1, 0, 1, 1]),
  ([1, 0, 0, 0, 0, 0, 0, 0, -1, 0], [1, 0, 0, 0, 0, 0, 0, 0, -1, 0], [0, 0, 0, 0, 0, 0, 0, 0, -1, 1]),
  ([0, 1, 0, 0, -1, 0, 0, 0, 0, 0], [0, 1, 0, 0, -1, 0, 0, 0, 0, 0], [0, 0, 0, 0, -1, 0, 1, 0, 0, 0]),
  ([0, 1, 0, 0, 0, 0, 1, 0, 0, 0], [0, 1, 0, 0, 0, 0, 1, 0, 0, 0], [0, 0, 1, 1, 0, 1, 1, 0, 0, 0]),
  ([0, 1, 0, 0, 0, 0, 0, 1, 0, 0], [0, 1, 0, 0, 0, 0, 0, 1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1]),
  ([0, 1, 0, 0, 0, 0, 0, 0, -1, 0], [0, 1, 0, 0, 0, 0, 0, 0, -1, 0], [0, 0, 0, 0, 0, 0, 0, 0, 0, -1]),
  ([0, 0, 1, 0, 0, -1, 0, 0, 0, 0], [0, 0, 1, 0, 0, -1, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 1, -1, 0, 0]),
  ([0, 0, 1, 0, 0, 0, -1, 0, 0, 0], [0, 0, 1, 0, 0, 0, -1, 0, 0, 0], [0, -1, -1, 1, 0, -1, 1, 0, 0, 1]),
  ([0, 0, 1, 0, 0, 0, 0, -1, 0, 0], [0, 0, 1, 0, 0, 0, 0, -1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 1, 0, -1]),
  ([0, 0, 0, 1, -1, 0, 0, 0, 0, 0], [0, 0, 0, 1, -1, 0, 0, 0, 0, 0], [0, 0, 0, 0, -1, -1, 1, 0, -1, 1]),
  ([0, 0, 0, 1, 0, 1, 0, 0, 0, 0], [0, 0, 0, 1, 0, 1, 0, 0, 0, 0], [0, 0, 0, 0, 0, 0, 1, 1, 0, 1]),
  ([0, 0, 0, 1, 0, 0, -1, 0, 0, 0], [0, 0, 0, 1, 0, 0, -1, 0, 0, 0], [0, 0, 0, -1, -1, 0, 0, 0, 0, -1]),
  ([0, 0, 0, 0, 1, -1, 0, 0, 0, 0], [0, 0, 0, 0, 1, -1, 0, 0, 0, 0], [0, 0, 0, 0, 0, -1, 0, 1, -1, 0]),
  ([0, 0, 0, 0, 0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 0, 0, 0, 0, 1, 1], [0, 0, 0, 0, 0, 0, 0, 0, 0, 1]),
  ([1, -1, 1, 0, 0, 0, 0, 0, 0, 0], [1, -1, 1, 0, 0, 0, 0, 0, 0, 0], [0, 0, 1, 0, 0, 1, 0, -1, -1, 1]),
  ([1, 0, 1, 0, 0, 0, -1, 0, 0, 0], [1, 0, 1, 0, 0, 0, -1, 0, 0, 0], [0, 1, 2, 0, 0, 2, 0, -1, -1, -1]),
  ([1, 0, 1, 0, 0, 0, 0, -1, 0, 0], [1, 0, 1, 0, 0, 0, 0, -1, 0, 0], [0, 0, 0, 0, 0, 0, 0, -1, -1, 1]),
  ([1, 0, 0, 1, 0, 0, -1, 0, 0, 0], [1, 0, 0, 1, 0, 0, -1, 0, 0, 0], [0, 0, 0, 1, 1, 0, 0, 0, 0, 0]),
  ([1, 0, 0, 0, 0, 0, 0, 0, -1, -1], [1, 0, 0, 0, 0, 0, 0, 0, -1, -1], [0, 0, 0, 0, 0, 0, 0, 0, 0, -1]),
  ([0, 1, -1, 0, 0, 0, 1, 0, 0, 0], [0, 1, -1, 0, 0, 0, 1, 0, 0, 0], [0, 1, 0, -1, 1, 0, -1, 0, 0, 0]),
  ([0, 0, 0, 1, -1, 1, 0, 0, 0, 0], [0, 0, 0, 1, -1, 1, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, -1, -1, 1, -1]),
  ([1, -1, 1, 0, 0, 0, -1, 0, 0, 0], [1, -1, 1, 0, 0, 0, -1, 0, 0, 0], [0, -1, -1, 0, -1, -1, 0, 1, 0, 0]),
  ([1, -1, 1, 0, 0, 0, 0, -1, 0, 0], [1, -1, 1, 0, 0, 0, 0, -1, 0, 0], [0, 0, 0, 0, 0, 0, 0, 0, 1, -1]),
  ([1, -1, 0, -1, 1, 0, 0, 0, 0, 0], [1, -1, 0, -1, 1, 0, 0, 0, 0, 0], [0, 0, 0, 0, 1, -1, 0, 0, 0, 0]),
  ([0, 1, 1, 0, -1, -1, 0, 0, 0, 0], [0, 1, 1, 0, -1, -1, 0, 0, 0, 0], [0, 0, 0, 0, 0, -1, -1, 0, 0, 0]),
  ([1, -1, -1, -1, 1, 1, 0, 0, 0, 0], [1, -1, -1, -1, 1, 1, 0, 0, 0, 0], [0, 0, 0, 0, 0, 1, 0, 0, 0, 0])
]
def pick {X : Type} (defaultValue : X) : List X → Nat → X
 | [], _ => defaultValue
 | x :: _, 0 => x
 | _ :: xs, n+1 => pick defaultValue xs n
def entry (v : Vec) (i : Nat) := pick 0 v i
def row (r : Nat) := pick ([],[],[]) rows r
def U (r i : Nat) := entry (row r).1 i
def V (r i : Nat) := entry (row r).2.1 i
def W (r i : Nat) := entry (row r).2.2 i
theorem rows_length : rows.length = 30 := by decide +kernel
theorem rows_shape : (rows.all fun t => t.1.length == 10 && t.2.1.length == 10 && t.2.2.length == 10) = true := by decide +kernel
theorem rows_symmetric : rows.map Prod.fst = rows.map (fun t => t.2.1) := by decide +kernel
def allBelow (f : Nat → Bool) : Nat → Bool
 | 0 => true
 | n+1 => allBelow f n && f n
theorem split_and {x y : Bool} (h : (x && y) = true) : x = true ∧ y = true := by
  cases x with
  | false => change false = true at h; cases h
  | true => exact ⟨rfl,h⟩
theorem allBelow_sound {f : Nat → Bool} {n : Nat} (h : allBelow f n = true) (i : Nat) (hi : i < n) : f i = true := by
  induction n with
  | zero => exact False.elim (Nat.not_lt_zero _ hi)
  | succ n ih =>
    have t := split_and (x := allBelow f n) (y := f n) h
    cases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with
    | inl l => exact ih t.1 l
    | inr e => exact e.symm ▸ t.2
theorem v_eq_u (r : Fin 30) : (row r.val).2.1 = (row r.val).1 := by
  have t : allBelow (fun i => decide ((row i).2.1 = (row i).1)) 30 = true := by decide +kernel
  exact of_decide_eq_true (allBelow_sound t r.val r.isLt)

def isum (f : Nat → Int) : Nat → Int
 | 0 => 0
 | n+1 => isum f n + f n
def coeff (i j k : Nat) := isum (fun r => W r k * (U r i * V r j)) 30
def delta (i j k : Nat) : Int := if i+j = k then 1 else 0
def grid (f : Nat → Nat → Nat → Bool) :=
  allBelow (fun i => allBelow (fun j => allBelow (f i j) 10) 10) 10
theorem grid_sound {f : Nat → Nat → Nat → Bool} (h : grid f = true) (i j k : Fin 10) :
    f i.val j.val k.val = true :=
  allBelow_sound (allBelow_sound (allBelow_sound h i.val i.isLt) j.val j.isLt) k.val k.isLt
theorem coeff_ok : grid (fun i j k => decide (coeff i j k = delta i j k)) = true := by decide +kernel
theorem tensor_identity_uvw (i j k : Fin 10) :
    coeff i.val j.val k.val = delta i.val j.val k.val :=
  of_decide_eq_true (grid_sound coeff_ok i j k)

universe u
structure ZAlg (R : Type u) where
  add : R → R → R
  zero : R
  smul : Int → R → R
  mul : R → R → R
  assoc : ∀ x y z, add (add x y) z = add x (add y z)
  comm : ∀ x y, add x y = add y x
  zeroAdd : ∀ x, add zero x = x
  addS : ∀ m n x, smul (m+n) x = add (smul m x) (smul n x)
  mulS : ∀ m n x, smul (m*n) x = smul m (smul n x)
  oneS : ∀ x, smul 1 x = x
  zeroS : ∀ x, smul 0 x = zero
  sAdd : ∀ m x y, smul m (add x y) = add (smul m x) (smul m y)
  addM : ∀ x y z, mul (add x y) z = add (mul x z) (mul y z)
  mAdd : ∀ x y z, mul x (add y z) = add (mul x y) (mul x z)
  sMul : ∀ m x y, mul (smul m x) y = smul m (mul x y)
  mulSm : ∀ m x y, mul x (smul m y) = smul m (mul x y)

variable {R : Type u} (A : ZAlg R)
def total (f : Nat → R) : Nat → R
 | 0 => A.zero
 | n+1 => A.add (total f n) (f n)
theorem total_congr {f g : Nat → R} {n : Nat} (h : ∀ i, i < n → f i = g i) :
    total A f n = total A g n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change A.add (total A f n) (f n) = A.add (total A g n) (g n)
    rw [ih (fun i l => h i (Nat.lt_succ_of_lt l)), h n (Nat.lt_succ_self n)]
theorem total_zero (n : Nat) : total A (fun _ => A.zero) n = A.zero := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change A.add (total A (fun _ => A.zero) n) A.zero = A.zero
    rw [ih, A.zeroAdd]
theorem total_add (f g : Nat → R) (n : Nat) :
    total A (fun i => A.add (f i) (g i)) n = A.add (total A f n) (total A g n) := by
  induction n with
  | zero => exact (A.zeroAdd _).symm
  | succ n ih =>
    change A.add (total A (fun i => A.add (f i) (g i)) n) (A.add (f n) (g n)) =
      A.add (A.add (total A f n) (f n)) (A.add (total A g n) (g n))
    rw [ih, A.assoc, A.assoc, ← A.assoc (total A g n), A.comm (total A g n) (f n), A.assoc]
theorem total_swap (m n : Nat) (f : Nat → Nat → R) :
    total A (fun i => total A (f i) n) m =
    total A (fun j => total A (fun i => f i j) m) n := by
  induction m with
  | zero => exact (total_zero A n).symm
  | succ m ih =>
    change A.add (total A (fun i => total A (f i) n) m) (total A (f m) n) =
      total A (fun j => A.add (total A (fun i => f i j) m) (f m j)) n
    rw [ih, total_add]
theorem total_hom (g : R → R) (hz : g A.zero = A.zero)
    (ha : ∀ x y, g (A.add x y) = A.add (g x) (g y)) (f : Nat → R) (n : Nat) :
    g (total A f n) = total A (fun i => g (f i)) n := by
  induction n with
  | zero => exact hz
  | succ n ih =>
    change g (A.add (total A f n) (f n)) = A.add (total A (fun i => g (f i)) n) (g (f n))
    rw [ha, ih]
theorem sZero (m : Int) : A.smul m A.zero = A.zero :=
  (congrArg (A.smul m) (A.zeroS A.zero).symm).trans
    ((A.mulS m 0 A.zero).symm.trans ((congrArg (fun z => A.smul z A.zero) (Int.mul_zero m)).trans (A.zeroS _)))
theorem zeroM (y : R) : A.mul A.zero y = A.zero :=
  (congrArg (fun x => A.mul x y) (A.zeroS y).symm).trans ((A.sMul 0 y y).trans (A.zeroS _))
theorem mZero (x : R) : A.mul x A.zero = A.zero :=
  (congrArg (A.mul x) (A.zeroS x).symm).trans ((A.mulSm 0 x x).trans (A.zeroS _))
theorem collect (f : Nat → Int) (x : R) (n : Nat) :
    total A (fun i => A.smul (f i) x) n = A.smul (isum f n) x := by
  induction n with
  | zero => exact (A.zeroS _).symm
  | succ n ih =>
    change A.add (total A (fun i => A.smul (f i) x) n) (A.smul (f n) x) = A.smul (isum f n + f n) x
    rw [ih, A.addS]

def lin (u : Nat → Int) (a : Nat → R) := total A (fun i => A.smul (u i) (a i)) 10
def formula (a b : Nat → R) (k : Nat) :=
  total A (fun r => A.smul (W r k) (A.mul (lin A (U r) a) (lin A (V r) b))) 30
def pairs (a b : Nat → R) (k : Nat) :=
  total A (fun i => total A (fun j => if i+j = k then A.mul (a i) (b j) else A.zero) 10) 10

theorem expand_row (a b : Nat → R) (u v : Nat → Int) (w : Int) :
    A.smul w (A.mul (lin A u a) (lin A v b)) =
    total A (fun i => total A (fun j => A.smul (w * (u i * v j)) (A.mul (a i) (b j))) 10) 10 := by
  have left (y : R) : A.mul (lin A u a) y =
      total A (fun i => A.mul (A.smul (u i) (a i)) y) 10 :=
    total_hom A (fun x => A.mul x y) (zeroM A y) (fun x z => A.addM x z y) _ _
  have right (x : R) : A.mul x (lin A v b) =
      total A (fun j => A.mul x (A.smul (v j) (b j))) 10 :=
    total_hom A (A.mul x) (mZero A x) (A.mAdd x) _ _
  have sc := total_hom A (A.smul w) (sZero A w) (A.sAdd w)
  rw [left, sc]
  apply total_congr A
  intro i _
  rw [right, sc]
  apply total_congr A
  intro j _
  rw [A.sMul, A.mulSm, A.mulS, A.mulS]
theorem full_expand (a b : Nat → R) (k : Nat) :
    formula A a b k =
    total A (fun i => total A (fun j => A.smul (coeff i j k) (A.mul (a i) (b j))) 10) 10 := by
  let F := fun r i j => A.smul (W r k * (U r i * V r j)) (A.mul (a i) (b j))
  have e : formula A a b k =
      total A (fun r => total A (fun i => total A (F r i) 10) 10) 30 :=
    total_congr A (fun r _ => expand_row A a b (U r) (V r) (W r k))
  rw [e, total_swap A 30 10 (fun r i => total A (F r i) 10)]
  apply total_congr A
  intro i _
  rw [total_swap A 30 10 (fun r j => F r i j)]
  apply total_congr A
  intro j _
  exact collect A (fun r => W r k * (U r i * V r j)) _ 30
theorem t10_formula_pairs (a b : Nat → R) (k : Nat) (hk : k < 10) :
    formula A a b k = pairs A a b k := by
  rw [full_expand]
  apply total_congr A
  intro i hi
  apply total_congr A
  intro j hj
  have e : coeff i j k = delta i j k := tensor_identity_uvw ⟨i,hi⟩ ⟨j,hj⟩ ⟨k,hk⟩
  rw [e]
  unfold delta
  cases Nat.decEq (i+j) k with
  | isTrue h => rw [ite_eq_left h, ite_eq_left h, A.oneS]
  | isFalse h => rw [ite_eq_right h, ite_eq_right h, A.zeroS]

def pad (a : Fin 10 → R) (i : Nat) := if h : i < 10 then a ⟨i,h⟩ else A.zero
theorem t10_bilinear_formula (a b : Fin 10 → R) (k : Fin 10) :
    formula A (pad A a) (pad A b) k.val = pairs A (pad A a) (pad A b) k.val :=
  t10_formula_pairs A _ _ _ k.isLt

theorem t10_bilinear_formula_zalg (B : ZAlg R) :
    rows.length = 30 ∧ ∀ (a b : Fin 10 → R) (k : Fin 10),
      formula B (pad B a) (pad B b) k.val = pairs B (pad B a) (pad B b) k.val :=
  ⟨rows_length, t10_bilinear_formula B⟩

def line (a b : Nat → R) (k i : Nat) : Nat → R
 | 0 => A.zero
 | j+1 => if i+j = k then A.add (line a b k i j) (A.mul (a i) (b j)) else line a b k i j
theorem collapse_line (a b : Nat → R) (k i n : Nat) :
    total A (fun j => if i+j = k then A.mul (a i) (b j) else A.zero) n = line A a b k i n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, line, ih]
    cases Nat.decEq (i+n) k with
    | isTrue h => rw [ite_eq_left h, ite_eq_left h]
    | isFalse h => rw [ite_eq_right h, ite_eq_right h, A.comm, A.zeroAdd]

def picked (a b : Nat → R) (k : Nat) : Nat → R
 | 0 => A.zero
 | i+1 => if i ≤ k then A.add (picked a b k i) (line A a b k i 10) else picked a b k i
theorem empty_line (a b : Nat → R) (k i n : Nat) (h : ¬ i ≤ k) :
    line A a b k i n = A.zero := by
  induction n with
  | zero => rfl
  | succ n ih =>
    have ne : i+n ≠ k := fun e => h (e ▸ Nat.le_add_right i n)
    rw [line, ite_eq_right ne, ih]
theorem collapse_outer (a b : Nat → R) (k n : Nat) :
    total A (fun i => line A a b k i 10) n = picked A a b k n := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [total, picked, ih]
    cases Nat.decLe n k with
    | isTrue h => rw [ite_eq_left h]
    | isFalse h => rw [ite_eq_right h, empty_line A a b k n 10 h, A.comm, A.zeroAdd]

def cauchy (a b : Nat → R) (k : Nat) :=
  total A (fun i => A.mul (a i) (b (k-i))) (k+1)
theorem picked_cauchy (a b : Nat → R) (k : Nat) (hk : k < 10) :
    picked A a b k 10 = cauchy A a b k := by
  have h0 (x : R) : A.add A.zero x = x := A.zeroAdd x
  cases k with
  | zero =>
    change total A (fun i => A.add A.zero (A.mul (a i) (b (0-i)))) (0+1) = cauchy A a b 0
    exact total_congr A (fun _ _ => h0 _)
  | succ k =>
    cases k with
    | zero =>
      change total A (fun i => A.add A.zero (A.mul (a i) (b (1-i)))) (1+1) = cauchy A a b 1
      exact total_congr A (fun _ _ => h0 _)
    | succ k =>
      cases k with
      | zero =>
        change total A (fun i => A.add A.zero (A.mul (a i) (b (2-i)))) (2+1) = cauchy A a b 2
        exact total_congr A (fun _ _ => h0 _)
      | succ k =>
        cases k with
        | zero =>
          change total A (fun i => A.add A.zero (A.mul (a i) (b (3-i)))) (3+1) = cauchy A a b 3
          exact total_congr A (fun _ _ => h0 _)
        | succ k =>
          cases k with
          | zero =>
            change total A (fun i => A.add A.zero (A.mul (a i) (b (4-i)))) (4+1) = cauchy A a b 4
            exact total_congr A (fun _ _ => h0 _)
          | succ k =>
            cases k with
            | zero =>
              change total A (fun i => A.add A.zero (A.mul (a i) (b (5-i)))) (5+1) = cauchy A a b 5
              exact total_congr A (fun _ _ => h0 _)
            | succ k =>
              cases k with
              | zero =>
                change total A (fun i => A.add A.zero (A.mul (a i) (b (6-i)))) (6+1) = cauchy A a b 6
                exact total_congr A (fun _ _ => h0 _)
              | succ k =>
                cases k with
                | zero =>
                  change total A (fun i => A.add A.zero (A.mul (a i) (b (7-i)))) (7+1) = cauchy A a b 7
                  exact total_congr A (fun _ _ => h0 _)
                | succ k =>
                  cases k with
                  | zero =>
                    change total A (fun i => A.add A.zero (A.mul (a i) (b (8-i)))) (8+1) = cauchy A a b 8
                    exact total_congr A (fun _ _ => h0 _)
                  | succ k =>
                    cases k with
                    | zero =>
                      change total A (fun i => A.add A.zero (A.mul (a i) (b (9-i)))) (9+1) = cauchy A a b 9
                      exact total_congr A (fun _ _ => h0 _)
                    | succ k =>
                      exact False.elim (Nat.not_lt_zero k (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ (Nat.lt_of_succ_lt_succ hk)))))))))))
theorem t10_formula_cauchy (a b : Nat → R) (k : Nat) (hk : k < 10) :
    formula A a b k = cauchy A a b k := by
  rw [t10_formula_pairs A a b k hk, ← picked_cauchy A a b k hk, ← collapse_outer]
  exact total_congr A (fun i _ => collapse_line A a b k i 10)


#print axioms rows_length
#print axioms rows_shape
#print axioms rows_symmetric
#print axioms split_and
#print axioms allBelow_sound
#print axioms v_eq_u
#print axioms grid_sound
#print axioms coeff_ok
#print axioms tensor_identity_uvw
#print axioms total_congr
#print axioms total_zero
#print axioms total_add
#print axioms total_swap
#print axioms total_hom
#print axioms sZero
#print axioms zeroM
#print axioms mZero
#print axioms collect
#print axioms expand_row
#print axioms full_expand
#print axioms t10_formula_pairs
#print axioms t10_bilinear_formula
#print axioms t10_bilinear_formula_zalg
#print axioms collapse_line
#print axioms empty_line
#print axioms collapse_outer
#print axioms picked_cauchy
#print axioms t10_formula_cauchy
end T10
