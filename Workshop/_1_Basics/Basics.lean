import Mathlib.Tactic

/-
## 0. Basics

`import Mathlib.Tactic` loads a part of *Mathlib*, the community Math library.
It can take a while to load, depending on your system.

You type symbols with a backslash followed by a short name, then a space or tab.

| Symbol | Type this | Symbol | Type this |
|--------|-----------|--------|-----------|
| `→`    | `\to`     | `∀`    | `\all`    |
| `∧`    | `\and`    | `∃`    | `\ex`     |
| `∨`    | `\or`     | `¬`    | `\not`    |
| `↔`    | `\iff`    | `≠`    | `\ne`     |
| `≤`    | `\le`     | `≥`    | `\ge`     |
| `ℕ`    | `\N`      | `ℤ`    | `\Z`      |
| `ℚ`    | `\Q`      | `ℝ`    | `\R`      |
| `⟨` `⟩` | `\<` `\>` | `·`    | `\.`      |
| `←`    | `\l`      | `∣`     | `\|`      |

Single-line comments start with `--`
Multi-line comments start with `/-` and end with `-/`
-/

/-
## 1. `#check` and `#eval`

* `#check e` tells you the **type** of `e`. Every expression in Lean has a type.
* `#eval e` **evaluates** the expression `e` and prints its value.

Put your cursor on each line below and look at the Infoview.

You can also see the type of any expression by hovering your cursor over it.
-/

#check 2
#eval 2

#check "Hello"
#eval "Hello"

#eval 2 + 2
#check 2 + 2

#eval 7 * 6
#check 7 * 6

/-
We can tell Lean which type we mean using `( ... : Type)`
-/
#check (3 : ℕ)
#check (3 : ℤ)
#check (3 : ℚ)
#check (3 : ℝ)

/-
Types have types too! The type of `ℕ` is `Type`.
-/
#check ℕ           -- ℕ : Type
#check ℝ           -- ℝ : Type

/-
Functions also have types. The type `ℕ → ℕ` is the type of functions from `ℕ` to `ℕ`.
-/
#check Nat.succ        -- Nat.succ : ℕ → ℕ; it sends a number to its successor
#eval Nat.succ 41      -- 42
#check Nat.succ 41     -- Nat.succ 41 : ℕ; a function applied to an input

/-!
## 2. Arithmetic expressions

The usual operations are available: `+`, `-`, `*`, `/`, `^` (power) and `%` (remainder).

There is one important fact to know:
* subtraction and division in `ℕ` are "truncated"
* division in `ℤ` is "truncated"

In `ℕ`, `a - b` evaluates to `0` whenever `b ≥ a`.
In `ℕ` and `ℤ`, `a / b` evaluates down to the nearest `ℕ` or `ℤ`.
Most blatantly, for any `ℕ`, `ℤ` or `ℚ`, `a / 0` evaluates to `0`.

We will see later how these do not compromise mathematical trust in Lean.
-/

#eval 10 - 3       -- 7
#eval 8 / 2        -- 4
#eval 7 % 2        -- 1
#eval 2 ^ 10       -- 1024

#eval 3 - 10         -- 0
#eval 7 / 2          -- 3
#eval (3 - 10) / 2   -- 0
#eval 3 / 0          -- 0

#eval (3 - 10 : ℤ)         -- -7
#eval (7 / 2 : ℤ)          -- 3
#eval ((3 - 10) / 2 : ℤ)   -- -4
#eval (3 / 0  : ℤ)         -- 0

#eval (3 - 10 : ℚ)         -- -7
#eval (7 / 2 : ℚ)          -- 7 / 2
#eval ((3 - 10) / 2 : ℚ)   -- -7 / 2
#eval (3 / 0 : ℚ)          -- 0

/-
Real numbers (`ℝ`) are non-computable (an `ℝ` is defined as a Cauchy Sequence).
Hence, `#eval √2` will fail.
-/
#check (7 / 2 : ℝ)
#check √2
#check Real.pi

/-
## 3. Propositions

The `Prop` type, short for *proposition*, represents mathematical statements.
These statements can be true or false.
-/

#check 2 < 3       -- 2 < 3 : Prop
#check 2 + 2 = 4   -- 2 + 2 = 4 : Prop
#check 2 + 2 = 5   -- 2 + 2 = 5 : Prop   (a false statement is still a statement)
#check 5 ≤ 5       -- 5 ≤ 5 : Prop
#check 5 ≠ 6       -- 5 ≠ 6 : Prop       (`≠` means "not equal")
#check 3 ∣ 12      -- 3 ∣ 12 : Prop       (`∣` means "divides"; type it as `\|`)

/-
For simple concrete statements like the above, Lean can *decide*
whether they are true or false, so `#eval` works on them.
-/
#eval 2 < 3        -- true
#eval 2 + 2 = 5    -- false
#eval 3 ∣ 12       -- true
#eval 100 % 7 = 2  -- true

/-
We can build more complex propositions using logical connectives.
-/

-- "and": both must hold
#check 2 < 3 ∧ 3 < 4

-- "or": at least one must hold
#check 2 < 3 ∨ 3 < 2

-- "implies": if the first holds, then so does the second
#check 5 < 3 → 5 < 4

-- "not": the statement fails
#check ¬ (2 + 2 = 5)

-- "if and only if": both imply each other
#check 2 < 3 ↔ 4 < 6

-- "for all": the statement holds for every natural number `n`
#check ∀ n : ℕ, n < n + 1

-- "there exists": the statement holds for at least one natural number `n`
#check ∃ n : ℕ, n * n = 49

/-
The logical connectives can also be nested.
-/

-- "For every `n`, there is some `m` bigger than `n`." (There is no largest number.)
#check ∀ n : ℕ, ∃ m : ℕ, n < m

-- "There is some `m` bigger than every `n`." (This one is false! Order matters.)
#check ∃ m : ℕ, ∀ n : ℕ, n < m

-- "Every natural number is even or odd."
#check ∀ n : ℕ, n % 2 = 0 ∨ n % 2 = 1

-- "If `n` is at least 10 then `n` is at least 5."
#check ∀ n : ℕ, n ≥ 10 → n ≥ 5

-- Bounded quantifiers: `∀ ε > 0, ...` is shorthand for `∀ ε, ε > 0 → ...`.
#check ∀ ε : ℝ, ε > 0 → ∃ δ : ℝ, δ > 0 ∧ δ < ε
#check ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), δ < ε      -- the same, written more compactly


/-
## Exercises: writing propositions

For each statement below, write a proposition expressing it in Lean.
Add `#check` in front of it. Lean must recognise its type as `Prop`.
Ensure that the proposition carries the same meaning as the statement.
-/

/-
1. Every natural number is either zero or the successor of another natural number.
-/


/-
2. Every integer has an additive inverse.
-/


/-
3. Every nonzero rational number has a multiplicative inverse.
-/


/-
4. A natural number is divisible by 6 if and only if it is divisible by both
2 and 3.
-/


/-
5. Between any two different rational numbers lies another rational number.
-/


/-
6. If a natural number divides each of two natural numbers, then it divides their sum.
-/


/-
7. There is a largest natural number.
-/


/-
8. No rational number has a square equal to 2.
-/


/-
9. There are three distinct natural numbers whose sum is 10.
-/


/-
10. The product of two nonzero integers is nonzero.
-/


/-
11. Fermat's Last Theorem: for every natural-number exponent greater than two,
there are no positive natural-number solutions to a^n + b^n = c^n.
-/


/-
## 4. Definitions

Definitions allow us to give a name to a frequently expression.

Here is the syntax of a definition in Lean:

```
def <name> (<arguments>) : <Type> := <term>
```
-/

def my_two : Nat := 2
#check my_two
#eval my_two

def my_hello : String := "hi"
#check my_hello
#eval my_hello

/-
In the context of math, we can give a frequently used proposition a name with a definition.
For defining a proposition, the <Type> in the definition syntax must be `Prop`.
-/

/-
`IsEven n` is the proposition that the remainder when `n` is divided by 2 is 0.
-/
def IsEven (n : ℕ) : Prop :=
  n % 2 = 0

/-
`IsOdd n` is the proposition that the remainder when `n` is divided by 2 is 1.
-/
def IsOdd (n : ℕ) : Prop :=
  n % 2 = 1

/-
`IsPrime` defines primality. A prime is a natural number at least two
whose only positive divisors are 1 and itself.
-/
def IsPrime (p : ℕ) : Prop :=
  (2 ≤ p) ∧ (∀ d : ℕ, (d ∣ p) → ((d = 1) ∨ (d = p)))

/-
The names make statements easier to read. Lean can unfold the
definitions whenever it needs their meanings.
-/
#check IsEven 28
#check IsOdd 17
#check IsPrime 17
#check ∀ n : ℕ, IsEven n ∨ IsOdd n


/-
## Exercises: named propositions

For each of the following, define the named proposition suggested in the question.
Then use the name to write a proposition expressing it in Lean.
Add `#check` in front of it. Lean must recognise its type as `Prop`.
Ensure that the proposition carries the same meaning as the statement.
-/

/-
12. Define `IsSquare n` to mean that `n` is a square natural number. Then state:
there are arbitrarily large square natural numbers.
-/


/-
13. Define `IsPowerOfTwo n` to mean that `n` is a power of two. Then state:
there are arbitrarily large powers of two.
-/


/-
14. Define `IsPythagoreanTriple a b c` to mean that `a`, `b`, and `c` are
positive natural-number side lengths of a right-angled triangle. Then state:
there is a Pythagorean triple with hypotenuse 5.
-/


/-
15. Define `Coprime a b` to mean that the only common natural-number divisor
of `a` and `b` is 1. Then state: every pair of consecutive natural numbers is
coprime.
-/


/-
16. Define `IsSumOfFourSquares n` to mean that `n` is a sum of four square
natural numbers. Then state Lagrange's four-square theorem: every natural
number is a sum of four squares.
-/


/-
17. Define `HasPrimeDivisor n` to mean that `n` has a prime natural-number
divisor. Then state: every natural number greater than 1 has a prime divisor.
-/


/-
18. Define `IsOddPrime p` to mean that `p` is both prime and odd. Then state:
every prime natural number greater than 2 is an odd prime.
-/


/-
19. Define `HasLargerPrime n` to mean that there is a prime natural number
larger than `n`. Then state Euclid's theorem: every natural number has a
larger prime.
-/


/-
20. Define `IsGoldbachNumber n` to mean that `n` is the sum of two prime
natural numbers. Then state Goldbach's conjecture: every even natural number
greater than 2 is a Goldbach number.
-/


/-
21. Define `IsTwinPrime p` to mean that `p` and `p + 2` are both prime. Then
state the twin prime conjecture: there are arbitrarily large twin primes.
-/

#check Prop

/-
## 5. Propositions-as-Types

The expression `(2 + 2 = 4 : Prop)` means that `2 + 2 = 4` has type `Prop`.
We call `2 + 2 = 4` a term of type `Prop`.
In Lean, a proposition like `2 + 2 = 4` is also a type, and its term is its proof.
The expression `(p : 2 + 2 = 4)` means that `p` is a proof of `2 + 2 = 4`.

In general, whenever we have `(p : Q)` and `(Q : Prop)`,
It means that `p` is a proof of `Q`, where `Q` is a proposition.

Hence, true propositions are types with their proof as their term,
and false propositions are types with no terms.

This can be a tricky concept to understand,
so it's alright if you don't get it immediately.

All you have to remember is that whenever you see `(p : <proposition>)`,
it means that `p` is a proof of `<proposition>`.
-/

/-
## 6. Theorems

Here is the syntax of a theorem in Lean:

```
theorem <name> (<arguments>) (<hypotheses>) : <goal> := by
  <tactic>
  <tactic>
  ...
```

Here is the syntax of a nameless theorem in Lean:

```
example (<arguments>) (<hypotheses>) : <goal> := by
  <tactic>
  <tactic>
  ...
```

* **Arguments** introduce the objects the theorem talks about: `(n : ℕ)`, `(x y : ℝ)`, ...
* **Hypotheses** are the assumptions. Each one is a *named proof* of a proposition:
  `(p : n > 3)` means "`p` is a proof that `n > 3`". You get to pick the name.
* The **goal** is the proposition we want to prove.
* After `:=` comes the proof. The word `by` switches Lean into *tactic mode*, where we build
  the proof step by step and watch the goal change in the Infoview.

Recall the propositions-as-types idea: a proof is a term whose type is the
proposition it proves. A theorem gives such a proof a name.
For example, `two_plus_two` is a proof whose type is the proposition `2 + 2 = 4`.
-/

theorem two_plus_two : 2 + 2 = 4 := by
  norm_num

#check two_plus_two

/-
A theorem can also take inputs. The theorem below takes a natural number `n`
and produces a proof that `n + 0 = n`.
-/

theorem natural_add_zero (n : ℕ) : n + 0 = n := by
  simp

/-
Therefore `natural_add_zero` is a function:

* its input is a natural number `n`;
* its output is a proof of `n + 0 = n`.

We can provide a specific `ℕ` as input to it.
-/

#check natural_add_zero
#check natural_add_zero 7

/-
The keyword `example` states a theorem without giving it a name. It is useful
for short demonstrations and practice. Here the tactic `exact` closes the goal
by supplying a term whose type is exactly the goal.
-/

example : 7 + 0 = 7 := by
  exact natural_add_zero 7

/-
If you do not yet know how to finish a proof, you can write `sorry` in place
of the missing proof. Lean will display a warning to remind you that the
proof is incomplete.
-/

theorem show_sorry (n : ℕ) : n + 0 = n := by
  sorry

/-
### An argument in brackets is a universal quantifier

Consider the following theorem. The argument `(n : ℕ)` is an argument to
the theorem. The goal is `n < n + 1`.
-/

theorem successor_is_larger_A (n : ℕ) : n < n + 1 := by
  simp

/-
We can put the same argument into the goal with `∀`.

At the start of this proof, the goal is `∀ n, n < n + 1`. The tactic `intro n`
moves the arbitrary natural number from the universal (`∀`) statement into the
local context and names it `n`. The remaining goal is `n < n + 1`, which is the
same goal as `successor_is_larger_A`.
-/

theorem successor_is_larger_B : ∀ n : ℕ, n < n + 1 := by
  intro n
  simp

/-
Both theorems `successor_is_larger_A` and `successor_is_larger_B` are proofs of
the same mathematical statement.

To summarize, these two forms say the same thing:

* `(n : ℕ)` before the colon makes a natural number an input to the theorem;
* `∀ n : ℕ, Q n` after the colon says that `Q n` holds for every natural
  number `n`.

Both describe a function that accepts a natural number `n` and returns a proof
of `Q n`.
-/

#check successor_is_larger_A
#check successor_is_larger_B

/-
### A hypothesis in brackets is an implication

Consider the following theorem. The hypothesis `(pDiv : 6 ∣ n)` is an
input to the theorem. The goal is `3 ∣ n`.

(In case you forgot, `a ∣ b` means `a` divides `b`. Type `∣` as `\|`.)
-/

theorem three_divides_A (n : ℕ) (pDiv : 6 ∣ n) : 3 ∣ n := by
  omega

/-
We can put the same hypothesis into the goal as the left-hand side of an
implication (`→`).

At the start of this proof, the goal is `6 ∣ n → 3 ∣ n`. The tactic
`intro pDiv` moves `6 ∣ n` from the left of the implication into the local
context and names its proof `pDiv`. The remaining goal is `3 ∣ n`, just as
in `three_divides_A`.
-/

theorem three_divides_B (n : ℕ) : 6 ∣ n → 3 ∣ n := by
  intro pDiv
  omega

/-
Both theorems `three_divides_A` and `three_divides_B` are proofs of the
same mathematical statement.

To summarize, these two forms say the same thing:

* `(p : P)` before the colon makes a proof of `P` an input to the theorem
* `P → Q` after the colon says that a proof of `P` can be turned into a proof
  of `Q`

Both describe a function that accepts a proof of `P` and returns a proof of
`Q`. We can see the similarity by checking their types.
-/

#check three_divides_A
#check three_divides_A

/-
Overall, arguments and hypotheses can both be moved into or out of the goal.
Hence, all three theorem statements below have the same meaning:
-/

theorem form_A (n : ℕ) (pBound : n ≥ 10) : n ≥ 5 := by sorry
theorem form_B (n : ℕ) : n ≥ 10 → n ≥ 5 := by sorry
theorem form_C : ∀ n : ℕ, n ≥ 10 → n ≥ 5 := by sorry

#check form_A
#check form_B
#check form_C
