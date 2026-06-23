import Mathlib.Tactic

/-
# Proofs and Propositions

In Lean, propositions have type `Prop`.

The term of a proposition is its proof.
-/

#check Prop          -- `Prop` has type `Type`
#check 1 = 1         -- `1 = 1` has type `Prop`
#check (rfl : 1 = 1) -- `rfl` here has type `1 = 1`

-- This makes `rfl` the proof for the proposition `1 = 1`

/-
Techincally, `rfl` is a proof for any `a = a`,
where `a` can be of any type.

By specifying the type of `rfl` as `1 = 1`,
Lean automatically set `a` to be `1 : Nat`.

The curly brackets around the arguments `α : Sort u`
and `a : α` mean they are implicit.
-/
#check rfl

/-
# Theorems

You can read `def n : Nat := 2`
as `n` has type `Nat` and its value is `2`.

Similarly, read `theorem t : 1 = 1 := rfl`
as `t` is a proof of `1 = 1` and the proof is `rfl`.
(essentially, `t`'s value is `rfl` and its type is `1 = 1`)
-/

-- Read this as `n` has type `Nat` and its value is `2`
def n : Nat := 2

/-
Read this as `t` is a proof of `1 = 1` and the proof is `rfl`
(essentially, `t`'s value is `rfl` and its type is `1 = 1`)
-/
theorem t : 1 = 1 := rfl

-- We can check that `t`'s type is `1 = 1`
#check t

-- `#eval t` fails as proofs are not computationally relevant

/-
We can also add assumptions in theorems.

Like over here, we assume that `h` is the proof of `0 < 1`,
and the theorem wants a proof of `0 < 1`.

Clearly, the proof is simply `h`
-/

theorem z_lt_o (h : 0 < 1) : 0 < 1 := h

/-
We can also use tactics to write this proof.
Tactics help us construct proofs interactively.
We can enter tactic mode by writing `by` after `:=`.
-/

theorem z_lt_o' (h : 0 < 1) : 0 < 1 := by
  -- notice that the infoview shows us the hypothesis and goal
  exact h

/-
`h` is the exact proof of the goal,
so the `exact h` tactic solves the goal
-/

/-
If we check the type of `z_lt_o`, we can see
that it can be expressed as `0 < 1 → 0 < 1`

Assuming a proof of `0 < 1` and then proving `0 < 1`
is the same as proving `0 < 1 → 0 < 1`

(`→` means "implies"; type it as `\imp` or `\to`)
-/

#check z_lt_o

/-
Let's prove `0 < 1 → 0 < 1` directly
-/

theorem z_lt_o_imp_z_lt_o : 0 < 1 → 0 < 1 := by
  -- we don't have any hypotheses right now
  -- use the `intro` tactic to assume a proof of `0 < 1`
  intro h
  -- we now have a proof `h` of `0 < 1` as a hypothesis
  -- use the `exact` tactic to finish the goal
  exact h

/-
Let's try another proof.
We assume that we have a natural number `n`,
and we have to show that `n = n`.
-/

theorem n_eq_n (n : Nat) : n = n := by
  -- the `rfl` tactic can prove this equality
  rfl

/-
If we check the type of `n_eq_n`, we can see
that it can be expressed as `∀ n : Nat, n = n`.

Assuming any `n : Nat` and then proving `n = n`
is the same as proving `∀ n : Nat, n = n`

(`∀` means "for all"; type it as `\for` or till `\forall`)
-/

#check n_eq_n

/-
Let's prove `∀ n : Nat, n = n` directly
-/

theorem fa_n_n_eq_n : ∀ n : Nat, n = n := by
  -- we don't have any hypotheses right now
  -- use the `intro n` tactic to assume any natural `n`
  intro n
  -- we now have an arbitrary natural `n` as a hypothesis
  -- use the `rfl` tactic to finish the goal
  rfl

/-
Let's go to the next proof.

Assume you have a proof for `0 < 1 → 0 < 2`,
and you have a proof for `0 < 1`.
Can you prove that `0 < 2`?

We will use the `apply` tactic here.
If we have a hypothesis `h : P → Q` and the goal is `Q`,
the tactic `apply h` changes the goal to `P`,
since proving `P` is sufficient to prove `Q` via `h`.
-/

theorem z_lt_two (h : 0 < 1 → 0 < 2) (z_lt_o : 0 < 1)
    : 0 < 2 := by
  -- take a look at the hypotheses we have
  -- we can "apply" the hypothesis `h` on our goal
  -- use the `apply` tactic
  apply h
  -- proving `0 < 1` is sufficient to prove `0 < 2` due to `h`
  -- the `apply` tactic changes the goal to proving `0 < 1` now
  -- use the `exact` tactic to prove the new goal
  exact z_lt_o

/-
Similarly, assume you have a proof for `∀ n : Nat, n < n + 1`
Can you prove `5 < 6`?
-/

theorem five_lt_six (h : ∀ n : Nat, n < n + 1) : 5 < 6 := by
  -- take a look at the hypothesis we have
  -- we can "apply" the hypothesis `h` on our goal
  -- use the `apply` tactic
  apply h
  -- the `apply` tactic specifies `h` to the case where `n = 5`
  -- this gives us a proof for `5 < 5 + 1` which is `5 < 6`

/-
We can use the `have` tactic to create a new hypothesis.
It requires us to supply a proof for the new hypothesis.

The syntax is `have <name> : <proposition> := <proof>`

Here's a contrived example just to show how `have` works.
-/

theorem two_eq_two : 2 = 2 := by
  -- there's no hypotheses right now
  have h : 2 = 2 := by rfl
  -- we have a proof `h` of `2 = 2` as a hypothesis now
  -- use the `exact` tactic to prove the goal
  exact h

/-
If we want more control over using a "for all" or "implies" statement,
we can supply the exact input to the "for all" or "implies" hypothesis.

For example, if `h` is a proof of `∀ n : Nat, n < n + 1`,
then `h 5` is a proof of `5 < 5 + 1`.

Use the `have` tactic to create this new hypothesis.
-/

theorem five_lt_six' (h : ∀ n : Nat, n < n + 1) : 5 < 6 := by
  -- take a look at the hypothesis we have
  -- let's have a hypothesis `g` to be a proof of `5 < 6`
  -- the proof would be `h 5`, with `5` as input to `h`
  have g : 5 < 6 := h 5
  -- we now have `g` as a proof of `5 < 6`
  -- this is exactly the goal, so use `exact` to finish it
  exact g

/-
Another example, if `h` is a proof of `0 < 1 → 0 < 2`,
and if `z_lt_o` is a proof of `0 < 1`,
then `h z_lt_o` is a proof of `0 < 2`.

Use the `have` tactic to create this new hypothesis.
-/

theorem z_lt_two' (h : 0 < 1 → 0 < 2) (z_lt_o : 0 < 1)
    : 0 < 2 := by
  -- take a look at the hypotheses we have
  -- let's have a hypothesis `g` to be a proof of `0 < 2`
  -- the proof would be `h z_lt_o`, with `z_lt_o` as input to `h`
  have g : 0 < 2 := h z_lt_o
  -- we now have `g` as a proof of `0 < 2`
  -- this is exactly the goal, so use `exact` to finish it
  exact g

/-
By the way, there are multiple ways of
automatically proving inequalities.

Use the `decide`, `simp`, `linarith` or `grind` tactics
-/

theorem five_lt_six_1 : 5 < 6 := by decide
theorem five_lt_six_2 : 5 < 6 := by simp
theorem five_lt_six_3 : 5 < 6 := by linarith
theorem five_lt_six_4 : 5 < 6 := by grind

/-
Let's try to prove `∃ n : Nat, n + 1 < 2`
(`∃` means `there exists`; type it as `\ex` or till `\exists`)
-/

theorem exists_n_pl_1_lt_2 : ∃ n : Nat, n + 1 < 2 := by
  -- we know that `n` must be `0` here
  -- use the `use` tactic to specify the value of `n`
  use 0
  -- notice that the goal is now `0 + 1 < 2`
  -- use the `simp` tactic to prove this inequality
  simp

/-
# Exercises

Ensure that you write the theorem statement correctly from the question.
You can choose any name for the theorem and assumptions.

## Easy

1. Prove that `4 = 4`
2. Prove that `1 + 3 = 4`
3. Prove that `1 + 2 * 3 + 4 ^ 5 = 1031`
4. Prove that `1 + 2 * 3 = 3 * 2 + 1`
5. Prove that `1 + 2 * 3 - 4 < 1 + 2 * 3 + 4`

## Medium

6. Prove that there exists a natural `n` such that `n + 12 = 5 * n`
7. Prove that for all naturals `n`, `n < n + 1`
8. Prove that there exists a natural `n` such that for any natural `m`, `n * m = 0`.
   Use the in-built theorem `Nat.zero_mul`, which is a proof of `∀ n : Nat, 0 * n = 0`.
   (hint: You can give a natural number from the hypotheses as input to `Nat.zero_mul`)
9. Prove that there exists a natural `n` such that for any natural `m`, `m + n = n`.
   Use the in-built theorem `Nat.add_zero`, which is a proof of `∀ n : Nat, n + 0 = n`.
10. Assuming that for any integer `z` (`z : Int`), `z ≤ 0` implies `0 ≤ |z|`,
    prove that `0 ≤ |-2|`, without using the `simp`, `grind`, or `decide` tactic.
    You can use the `linarith` tactic.
    (`|z|` means absolute value of `z`) (type `≤` as `\le`)

## Hard

11. Assuming that for all naturals `n`, `n ≠ 0` implies `n` divides `2 * n`, and
    assuming that for all naturals `n`, `n` divides `2 * n` implies that `n` divides `4 * n`,
    prove that for all naturals `n`, `n ≠ 0` implies `n` divides `4 * n`.
    (you can type `≠` as `\ne`) (`n` divides `m` is written as `n ∣ m`)
    (for example, `n` divides `2 * n` would be written as `n ∣ 2 * n`)
    (note that `∣` is different from the `|` char on your keyboard; `∣` is typed as `\|`)
12. Assuming that for any naturals `a`, `b`, `c`, `a + c = b + c` implies `a = b`, and
    assuming that for any naturals `a`, `b`, `c`, `a = b` implies `a * c = b * c`,
    prove that for any naturals `a`, `b`, `c`, `a + c = b + c` implies `a * c = b * c`.
    (you can use the `intro` tactic to introduce multiple hypotheses at once, like `intro a b c`)
-/

/-
Let's prove that `0 < 1 ∧ 1 < 2`.

Here, `∧` means "and"; type it as `\and`
-/

theorem double_ineq : 0 < 1 ∧ 1 < 2 := by
  -- take a look at the goal
  -- use the `constructor` tactic to take the goal apart
  constructor
  -- we now have two goals - `left` and `right`
  -- clearly, the `decide` tactic should handle both goals
  -- the current goal is `left`
  · decide
  -- only goal `right` left now
  · decide
  -- it looks neat to use `·` to separate the proofs of different goals
  -- type it as `\.`

/-
Suppose tactic `tac1` splits the goal into multiple parts,
and tactic `tac2` can solve each goal,
use `tac1 <;> tac2` to solve the entire goal.
-/

theorem double_ineq' : 0 < 1 ∧ 1 < 2 := by
  constructor <;> decide

/-
Suppose we were given the theorem `z_lt_two` (line 151)
with the two arguments `h` and `z_lt_o` merged into
one argument with an `and` statement.

The meaning of the theorem has not changed.
-/

theorem z_lt_two'' (h : (0 < 1 → 0 < 2) ∧ 0 < 1)
    : 0 < 2 := by
  -- take a look at the hypotheses we have
  -- we can take apart `h` into `h1` and `h2`
  -- use the `obtain` tactic to achieve this
  obtain ⟨h1, h2⟩ := h
  -- we now have the same goal state as the original `z_lt_two` theorem
  -- use the `apply` and `exact` tactics to solve the goal
  apply h1
  exact h2

/-
Let's assume that for some `n : Nat`,
we know that `∃ m, 2 * m = n`.
Can we show that `∃ k, 2 * k = n + 2`?
-/

theorem next_even (n : Nat) (h : ∃ m, 2 * m = n)
    : ∃ k, 2 * k = n + 2 := by
  -- there must be an `m` which satisfies `2 * m = n`
  -- use the `obtain` tactic to obtain `m` along with
  -- the proof `hm` that `2 * m = n`
  obtain ⟨m, hm⟩ := h
  -- clearly, the `k` in the goal must be `m + 1`
  -- use the `use` tactic to set its value as `m + 1`
  use m + 1
  -- the `linarith` tactic can solve this goal now
  linarith

/-
Suppose we are given that for some `n`, `n = 1`.
Prove that `n + 1 = 2`
-/

theorem substitute (n : Nat) (h : n = 1)
    : n < 2 := by
  -- take a look at the hypotheses
  -- we want to substitute `n` as `1` in the goal
  -- use the `rw [_]` (rewrite) tactic
  rw [h]
  -- `1` is now in place of `n` in the goal
  -- use `decide` to solve the goal
  decide

/-
If we reverse `h` to be a proof of `1 = n`,
the `rw` tactic does not work anymore.

If `h` is a proof of an equation,
`rw [h]` substitutes the LHS with the RHS.
`rw [← h]` substitutes the RHS with the LHS.
(type `←` as `\l`)
-/

theorem substitute_rev (n : Nat) (h : 1 = n)
    : n < 2 := by
  -- take a look at the hypotheses
  -- we want to substitute `n` as `1` in the goal
  -- use the `rw [← _]` tactic
  rw [← h]
  -- `1` is now in place of `n` in the goal
  -- use `decide` to solve the goal
  decide

/-
Suppose we were given that some `n` is either 6 or 14,
and we have to prove that `∃ m, 2 * m = n`.

`∨` means "or"; type it as `\or`
-/

theorem either_even (n : Nat) (h : n = 6 ∨ n = 14)
    : ∃ m, 2 * m = n := by
  -- take a look at the hypotheses
  -- use the `rcases` tactic to split `h`
  -- into either `h1` or `h2`
  rcases h with hl | hr
  -- the first case is `inl`, with `h1 : n = 6`
  -- use the `rw [_]` tactic
  · rw [hl]
    use 3
    -- the goal produced after `use 3` would be `2 * 3 = 6`
    -- the `use` tactic tries to automatically prove this
    -- and it is able to, which solves the goal
  -- the second case is `inr`, with `h2 : n = 14`
  · rw [hr]
    use 7

/-
Suppose we were given that some `n` is either 6 or 14,
and we have to prove that either `n - 1 = 5` or `n + 1 = 15`.
-/

theorem weird_either (n : Nat) (h : n = 6 ∨ n = 14)
    : n + 1 = 15 ∨ n - 1 = 5 := by
  -- use the `rcases` tactic to split `h`
  -- into either `h1` or `h2`
  rcases h with hl | hr
  -- the first case is `inl`, with `h1 : n = 6`
  -- since the goal is an `or` statement,
  -- we can pick which side we want to prove
  -- use the `right` tactic to pick the right side of goal
  · right
    rw [hl]
    -- the goal produced after `rw [h1]` would be `6 - 1 = 5`
    -- the `rw` tactic tries to automatically prove this
    -- and it is able to, which solves the goal
  -- for the `inr` case with `h2 : n = 14`
  -- use the `left` tactic to pick the left side of goal
  · left
    rw [hr]

/-
Check out the signatures of the following in-built theorems
-/

#check Nat.add_zero
#check Nat.zero_add
#check Nat.mul_zero
#check Nat.zero_mul
#check Nat.add_comm
#check Nat.add_assoc
#check Nat.mul_comm
#check Nat.mul_assoc
#check Nat.mul_add
#check Nat.add_mul

/-
We can use some of these in the `rw` tactic to solve equations.
-/

theorem calc1 (a b c d : Nat) (h : a * b = d)
    : a * (b + c) = c * a + d := by
  rw [Nat.mul_add]
  rw [h]
  rw [Nat.add_comm]
  rw [Nat.mul_comm]

theorem calc2 (a b c d : Nat)
    : a * (b * (c + d) + c) = c * a + b * (d + c) * a := by
  rw [Nat.mul_add]
  rw [Nat.add_comm]
  rw [Nat.mul_comm]
  -- I want to change `a * (b * (c + d))` to `(b * (c + d)) * a`
  -- but `rw [Nat.mul_comm]` would flip `c * a` to `a * c`,
  -- as it occurs first
  -- use the `nth_rewrite` tactic with `2` to target the second one
  nth_rewrite 2 [Nat.mul_comm]
  -- another way is to specify the arguments to the theorem
  -- to target `c + d` for `Nat.add_comm`,
  -- specifying `c` is enough to find `c + d` to target
  rw [Nat.add_comm c]

/-
Of course, this is quite tedious.
Use automated tactics like `grind` to solve these.
-/

theorem calc1' (a b c d : Nat) (h : a * b = d)
    : a * (b + c) = c * a + d := by
  grind

theorem calc2' (a b c d : Nat)
    : a * (b * (c + d) + c) = c * a + b * (d + c) * a := by
  grind

/-
# Exercises

Ensure that you write the theorem statement correctly from the question.
You can choose any name for the theorem and assumptions.

## Easy

1. Prove that there exists `x` and `y` such that `2 * x + y = 4` and `x + 2 * y = 5`

-/
