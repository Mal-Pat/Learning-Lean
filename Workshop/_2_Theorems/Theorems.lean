/-
# Introduction to Lean: theorems

Work through the examples and exercises in order. Each group ends with a
short explanation of the ideas you've used. Our proof tactics are `exact`
and `have`; check the Infoview as you move through a proof.

| Symbol | Input   | Meaning               |
|--------|---------|-----------------------|
| ℕ      | \N      | Natural numbers       |
| ≠      | \ne     | Not equal to          |
| ≤      | \le     | Less than or equal to |
| →      | \to     | Implication           |
| ∀      | \forall | For all               |

Type a shortcut, then press Tab or Space. Write your solutions below the
questions.
-/

import Mathlib.Data.Nat.Basic

/-! ## 1. Reuse a proof -/

/-
Mathlib already has a proof that `0 < 1`, named `Nat.zero_lt_one`.
Use it to give this fact a name of our own.
-/
theorem oneIsPositive : 0 < 1 := by
  exact Nat.zero_lt_one

#check oneIsPositive       -- 0 < 1

/-
A **theorem declaration** names a proof. Its basic syntax is:

`theorem <name> : <statement> := <proof>`

In the examples above, we write the proof as a tactic block:

`theorem <name> : <statement> := by`
`  exact <existing proof>`

The statement follows `:`, and the proof follows `:=`.
The keyword `by` starts a tactic proof.
The tactic **`exact`** finishes the goal using a proof of the required statement.
Put your cursor after `by`, then after `exact`, to see the goal disappear.
-/

/-
The keyword **`sorry`** is a temporary placeholder for any proof. For example:

`theorem unfinished : 0 < 1 := by sorry`

Lean accepts it with a warning, but the statement remains **unproved**.
Replace `sorry` with a complete proof when you're ready.
-/

/-
1. Write a theorem named `zeroNeOne` with statement `0 ≠ 1`.
   Follow the example, using `Nat.zero_ne_one` after `exact`.
   Check the type of your theorem.
-/

/-
2. Write another theorem proving `0 < 1`, this time using `oneIsPositive`
   after `exact`. Check that its type is the same as `oneIsPositive`'s.
-/

/-! ## 2. Supply numbers -/

/-
The library theorem `Nat.add_comm` says that addition commutes.
Try choosing the numbers in its statement.
-/
#check Nat.add_comm        -- (n m : ℕ) : n + m = m + n
#check Nat.add_comm 3      -- ∀ m : ℕ, 3 + m = m + 3
#check Nat.add_comm 3 8    -- 3 + 8 = 8 + 3

theorem twoAddFiveComm : 2 + 5 = 5 + 2 := by
  exact Nat.add_comm 2 5

/-
The library theorem `Nat.add_zero` says that `n + 0 = n` for any natural
number `n`. This time, we supply just one number.
-/
#check Nat.add_zero        -- (n : ℕ) : n + 0 = n
#check Nat.add_zero 7      -- 7 + 0 = 7
#check Nat.add_zero 12     -- 12 + 0 = 12

theorem sevenAddZero : 7 + 0 = 7 := by
  exact Nat.add_zero 7

/-
Supplying numbers **specialises** a universal theorem. After `Nat.add_comm 2`,
one number is still needed; after `Nat.add_comm 2 9`, we have a proof of a
particular equality. This is function application, just as in Basics.
Lean also recognises `7.succ` as `8`, so the proof in exercise `5` fits its goal.
-/

/-
3. Prove `7 + 3 + 5 = 7 + (3 + 5)` using `Nat.add_assoc`.
   Its signature is `Nat.add_assoc (n m k : ℕ) : n + m + k = n + (m + k)`.
-/

/-
4. Predict the types of `Nat.add_comm 2` and `Nat.add_comm 2 9`, then
   check them. Use the second expression to prove `2 + 9 = 9 + 2`.
-/

/-
5. Check `Nat.lt_succ_self`, then use it to prove `7 < 8`.
   Its statement is `∀ n : ℕ, n < n.succ`, where `n.succ` is `n + 1`.
-/

/-! ## 3. Supply proofs -/

/-
The library theorem `Nat.lt_succ_self` says that each natural number is
less than its successor. Supply a number to get a particular strict inequality.
-/
#check Nat.lt_succ_self    -- (n : ℕ) : n < n.succ
#check Nat.lt_succ_self 3  -- 3 < 3.succ
#check Nat.lt_succ_self 5  -- 5 < 5.succ

theorem threeLtFour : 3 < 4 := by
  exact Nat.lt_succ_self 3

/-
The library theorem `Nat.le_of_lt` says that if `n < m`, then `n ≤ m`.
Supply a proof of the strict inequality to obtain a proof of the non-strict one.
-/
#check Nat.le_of_lt        -- ∀ {n m : ℕ}, n < m → n ≤ m
#check Nat.le_of_lt threeLtFour -- 3 ≤ 4
#check Nat.le_of_lt (Nat.lt_succ_self 5) -- 5 ≤ 5.succ

theorem threeLeFour : 3 ≤ 4 := by
  exact Nat.le_of_lt threeLtFour

theorem threeLeFourDirect : 3 ≤ 4 := by
  exact Nat.le_of_lt (Nat.lt_succ_self 3)

/-
An **implication** takes a proof of its premise and gives a proof of its
conclusion. Here `threeLtFour` (or `Nat.lt_succ_self 3`) supplies the proof
of `3 < 4`.
-/

/-
The braces in `{n m : ℕ}` mark **implicit arguments** of `Nat.le_of_lt`.
Its first explicit input is a proof of `n < m`. Since `Nat.lt_succ_self 3`
proves `3 < 4`, Lean infers `n := 3` and `m := 4` from that proof.

We can also choose these values using **named arguments** in parentheses:
`Nat.le_of_lt (n := 3) (m := 4) threeLtFour`.
The names come from the signature. We can specify just one and let Lean
infer the other. In signatures, parentheses mark explicit inputs, as in
`Nat.add_comm (n m : ℕ)`.
-/

/-
6. Prove `7 ≤ 8` using `Nat.le_of_lt` and `Nat.lt_succ_self 7`.
   Put parentheses around the expression you supply as the proof input.
-/

/-
7. Which applications are valid? Predict their types, then check separately.

- `Nat.le_of_lt threeLtFour`
- `Nat.le_of_lt (3 < 4)`
- `Nat.le_of_lt 3`
-/

/-
8. Try choosing the numbers by name. Which commands work, and what types
   do they report? For any rejected command, change just one number to fix it.

- `#check Nat.le_of_lt (n := 3) (m := 4)`
- `#check Nat.le_of_lt (m := 4) threeLtFour`
- `#check Nat.le_of_lt (n := 4) threeLtFour`
-/

/-! ## 4. Keep intermediate facts with `have` -/

/-
Here the strict inequality is a local step in the proof.
-/
theorem fourLeFive : 4 ≤ 5 := by
  have h : 4 < 5 := by
    exact Nat.lt_succ_self 4
  exact Nat.le_of_lt h

/-
Think of `have` as a **mini-theorem inside the theorem**. Put your cursor
after its `by`: the Infoview goal changes from `4 ≤ 5` to `4 < 5`.
After the indented `exact`, we return to the main goal `4 ≤ 5`, with
the local proof `h : 4 < 5` available to use.
-/

/-
9. Prove `10 ≤ 11` with the same two-step pattern. Use `have` to name a
   proof of `10 < 11`, then use that local proof to finish.
-/

/-
We can also combine two facts. Transitivity needs a proof of each premise.
-/
#check Nat.le_trans        -- ∀ {n m k : ℕ}, n ≤ m → m ≤ k → n ≤ k

theorem threeLeFive : 3 ≤ 5 := by
  have h34 : 3 ≤ 4 := by
    exact threeLeFour
  have h45 : 4 ≤ 5 := by
    exact fourLeFive
  exact Nat.le_trans h34 h45

/-
Write each intermediate fact with its own tactic proof:

`have h : P := by`
`  exact <proof>`

Each local name is available in the rest of the main proof. Inspect the
context before the final `exact` to see both intermediate facts.
Use this form for the `have` statements in the exercises too.
-/

/-
10. Prove `3 ≤ 6` using two intermediate facts: `3 ≤ 4` and `4 ≤ 6`.
    Get the first from `threeLeFour`, and the second from
    `Nat.le_add_right 4 2`. Its signature is
    `Nat.le_add_right (n k : ℕ) : n ≤ n + k`.
-/

/-! ## 5. Replace numbers with variables -/

/-
The same proof pattern can work for an arbitrary natural number.
-/
theorem addZero (n : ℕ) : n + 0 = n := by
  exact Nat.add_zero n

/-
For all natural numbers `a`, `b`, and `k`, if `a ≤ b`, then `a + k ≤ b + k`.
Use the given inequality in place of a fixed proof such as `threeLeFour`.
-/
#check Nat.add_le_add_right -- ∀ {n m : ℕ}, n ≤ m → ∀ k : ℕ, n + k ≤ m + k

theorem addLeAddRight (a b k : ℕ) (hab : a ≤ b) : a + k ≤ b + k := by
  exact Nat.add_le_add_right hab k

/-
A **number parameter** such as `(n : ℕ)` represents an arbitrary input:
the theorem holds *for all* such numbers. A **hypothesis parameter** such as
`(hab : a ≤ b)` is a given proof: the conclusion holds *if* the premise holds.
Inside the proof, both kinds of parameters are available by name.

If you're thinking that a number parameter should be equivalent to *for all*
(`∀`), and a hypothesis parameter to an implication (`→`) with the hypothesis
as its premise and the goal as its conclusion, you're absolutely correct.
We'll explore these equivalences in the next section.
-/

/-
11. Prove `n ≤ n + 1` for an arbitrary input `n : ℕ`.
    Use `have` with `Nat.lt_succ_self n`, then finish with `Nat.le_of_lt`.
-/

/-
12. With inputs `a b c : ℕ`, `hab : a < b`, and `hbc : b < c`, prove `a ≤ c`.
    First obtain the two non-strict inequalities with `have`, then use
    transitivity. Use `Nat.le_of_lt` and `Nat.le_trans`.
-/

/-
13. With inputs `a b k : ℕ` and `hab : a ≤ b`, prove `a ≤ b + k`.
    Use `Nat.le_add_right` for an intermediate fact, then `Nat.le_trans`.
-/

/-! ## 6. Write the same statement in different forms -/

/-
Compare this declaration below with `addLeAddRight`. They have the same
type and take the same inputs.
-/
theorem addLeAddRightForAll : ∀ a b k : ℕ, a ≤ b → a + k ≤ b + k := by
  exact addLeAddRight

#check (addLeAddRight)
#check (addLeAddRightForAll)
#check addLeAddRightForAll 3 4 2  -- 3 ≤ 4 → 3 + 2 ≤ 4 + 2
#check addLeAddRightForAll 3 4 2 threeLeFour -- 3 + 2 ≤ 4 + 2

/-
These are two equivalent ways to arrange a universal (`∀`) declaration:

- **Quantified form:** `∀ n : ℕ, ...` after the colon.
- **Parameter form:** `(n : ℕ)` before the colon.

These are two equivalent ways to arrange an implication (`→`) declaration:

- **Arrow form:** `P → Q` after the colon.
- **Hypothesis parameter form:** `(h : P)` before the colon, with conclusion `Q`.

Keep the input order when converting. **Practical tip:** `#check (theoremName)`
displays the full type after the colon; without parentheses, Lean displays
the parameters beside the name. This display choice works for either form.
-/

/-
14. Write two theorems that state "for all natural numbers `a` and `b`,
    `a * b = b * a`" in two different ways: with the variables before the colon,
    and with `∀` after the colon. Leave the proofs as `sorry`. Compare their
    types, then predict and check the types after supplying just `6`, and after
    supplying `6` and `9`.
-/

/-
15. Write two theorems that state "for all natural numbers `n`, if `0 < n`,
    then `1 ≤ n`" in three ways: with all inputs after the colon; with `n`
    before the colon and an arrow after it; and with both `n` and a hypothesis
    parameter before the colon. Leave the proofs as `sorry`. Compare their full
    types, and then their types after supplying `5`.
-/

/-! ## 7. Statements, types, and proofs -/

/-
Compare a statement with a proof you've already used.
-/
#check (3 < 4)             -- Prop
#check threeLtFour         -- 3 < 4

/-
16. Which expressions below have type `3 ≤ 4`? Check your choices using
    `#check (<expression> : 3 ≤ 4)`. Try rejected choices separately too.

- `(3 ≤ 4)`
- `threeLeFour`
- `Nat.le_of_lt threeLtFour`
- `4`
-/

/-
This is **propositions as types**: a proposition is a type, and a proof is
a term of that type. Here `threeLtFour` is a term of type `3 < 4`.
Just as `(n : ℕ)` asks for a number, `(hab : a ≤ b)` asks for a proof
of the inequality.
-/

/-! ## 8. Mixed practice -/

/-
For exercises `17`–`22`, group the declarations that are **equivalent forms**.
When writing the theorems in Lean, add `:= by sorry` to each header, after
which you can `#check` the theorem name to view the type and provide inputs.

For exercises `23`–`28`, write complete proofs using `have` and `exact`.
Inspect the theorems provided using `#check` to view their signature.
-/

/-
17. Which declarations express the same universal statement?

- `theorem commA : ∀ a b : ℕ, a + b = b + a`
- `theorem commB (x y : ℕ) : x + y = y + x`
- `theorem commC (a : ℕ) : a + 3 = 3 + a`
-/

/-
18. Compare the premise and conclusion in each declaration.
    Which declarations are equivalent forms?

- `theorem orderA (a b : ℕ) : a < b → a ≤ b`
- `theorem orderB (a b : ℕ) (h : a ≤ b) : a < b`
- `theorem orderC (a b : ℕ) (h : a < b) : a ≤ b`
-/

/-
19. Do these declarations all have the same full type? Predict the type
    left after supplying `3` and `4` to each, then check your predictions.

- `theorem addA : ∀ a b k : ℕ, a ≤ b → a + k ≤ b + k`
- `theorem addB (a b k : ℕ) (h : a ≤ b) : a + k ≤ b + k`
- `theorem addC (a b : ℕ) : ∀ k : ℕ, a ≤ b → a + k ≤ b + k`
-/

/-
20. Which declarations have the same full type? Predict the type left after
    supplying `3`, `4`, and `5` to each, then check your predictions.

- `theorem chainA : ∀ a b c : ℕ, a ≤ b → b ≤ c → a ≤ c`
- `theorem chainB (a b c : ℕ) (hbc : b ≤ c) (hab : a ≤ b) : a ≤ c`
- `theorem chainC (a b c : ℕ) (hab : a ≤ b) : b ≤ c → a ≤ c`
-/

/-
21. Which declarations are equivalent forms?

- `theorem boundA : ∀ n : ℕ, ∃ m : ℕ, n ≤ m`
- `theorem boundB : ∃ m : ℕ, ∀ n : ℕ, n ≤ m`
- `theorem boundC (n : ℕ) : ∃ m : ℕ, n ≤ m`
-/

/-
22. Which declarations are equivalent forms? After supplying the number
    inputs, count the proof inputs still needed and state their types.

- `theorem productA (a b k : ℕ) (hab : a ≤ b) (hk : 0 < k) : k * a ≤ k * b`
- `theorem productB : ∀ x y z : ℕ, x ≤ y → z * x ≤ z * y`
- `theorem productC (a b k : ℕ) (hab : a ≤ b) : k * a ≤ k * b`
-/

/-
23. Prove "for all natural numbers `a`, `b`, and `c`,
    `a + b + c = a + (b + c)`" in both quantified form and parameter form.
    Use `Nat.add_assoc` (`#check` it to view its signature). Predict and
    check both types after supplying `2` and `3`, then after also supplying `4`.
-/

/-
24. With natural numbers `a`, `b`, `c`, and `d`, and hypotheses
    `hab : a ≤ b`, `hbc : b ≤ c`, and `hcd : c ≤ d`, prove `a ≤ d`.
    Use `Nat.le_trans` twice, recording an intermediate fact with `have`.
-/

/-
25. With inputs `a b k : ℕ` and `hab : a < b`, prove `a + k ≤ b + k`.
    Use `Nat.le_of_lt` and `Nat.add_le_add_right`.
-/

/-
26. With inputs `a b c k : ℕ` and hypotheses `hab : a ≤ b` and `hbc : b ≤ c`,
    prove `k + a ≤ k + c`. Use `Nat.le_trans` and `Nat.add_le_add_left`.
-/

/-
27. With inputs `a b k : ℕ` and `hab : a < b`, prove `k * a ≤ k * b`.
    Use `Nat.le_of_lt` and `Nat.mul_le_mul_left`. Notice the order of
    `Nat.mul_le_mul_left`'s explicit inputs.
-/

/-
28. Prove "for all natural numbers `a`, `b`, `c`, and `k`, if `a ≤ b`
    and `b ≤ c`, then `a + k ≤ c + k`". Give one declaration with all
    inputs before the colon, and another with all inputs after it.
    Use `Nat.le_trans` and `Nat.add_le_add_right`.
    Predict and check the type after supplying `3`, `4`, `5`, `2`, and
    `threeLeFour`, then supply `fourLeFive` to obtain the conclusion.
-/
