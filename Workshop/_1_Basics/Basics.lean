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

/-!
## 7. Mathematical proofs using Tactics

Let's go through the proofs below and understand what's going on.
-/

/-
### 1. There are infinitely many primes

Problem statement: Above every natural-number bound there is a prime.

Natural language proof: Fix a bound `N` and consider `N! + 1` (Lean writes
the factorial as `N.factorial`). This number exceeds 1, so Mathlib's
`Nat.exists_prime_and_dvd` supplies a prime `p` dividing it. Suppose that
`p ≤ N`. Since `p` is positive, Mathlib's `Nat.dvd_factorial` then says that
`p` divides `N!`. A number dividing both `N!` and `N! + 1` divides 1, which
is impossible for a prime. Thus `p > N`, and this `p` is the required prime.
-/

theorem workshop_infinitely_many_primes :
    ∀ N : ℕ, ∃ p : ℕ, Nat.Prime p ∧ N < p := by
  intro N
  have pNotOne : N.factorial + 1 ≠ 1 := by
    have pPositive : 0 < N.factorial := Nat.factorial_pos N
    linarith only [pPositive]
  obtain ⟨p, pPrime, pDiv⟩ := Nat.exists_prime_and_dvd pNotOne
  use p
  constructor
  · exact pPrime
  · by_contra pNotLarge
    push Not at pNotLarge
    have pDivFactorial : p ∣ N.factorial :=
      Nat.dvd_factorial pPrime.pos pNotLarge
    have pDivOne : p ∣ 1 :=
      (Nat.dvd_add_iff_right pDivFactorial).mpr pDiv
    exact pPrime.not_dvd_one pDivOne

/-
### 2. There are infinitely many odd primes

Problem statement: However far along the natural numbers we go, there is a
larger prime whose remainder modulo 2 is 1.

Natural language proof: Fix `N` and use Euclid's theorem above with the
larger bound `N + 3`. It supplies a prime `p` above that bound, so `p` cannot
equal 2. Mathlib's `Nat.Prime.eq_two_or_odd` says every prime is either 2 or
odd. The first case contradicts `p ≠ 2`; in the second, choose `p` and
combine its size, primality, and oddness.
-/

theorem workshop_infinitely_many_odd_primes :
    ∀ N : ℕ, ∃ p : ℕ, N < p ∧ Nat.Prime p ∧ p % 2 = 1 := by
  intro N
  obtain ⟨p, pPrime, pLarge⟩ := workshop_infinitely_many_primes (N + 3)
  have pNotTwo : p ≠ 2 := by linarith only [pLarge]
  have pParity : p = 2 ∨ p % 2 = 1 := pPrime.eq_two_or_odd
  rcases pParity with pTwo | pOdd
  · exact False.elim (pNotTwo pTwo)
  · use p
    constructor
    · linarith only [pLarge]
    · constructor
      · exact pPrime
      · exact pOdd

/-
### 3. A prime divides a square exactly when it divides its base

Problem statement: For a prime `p`, divisibility of `n * n` by `p` is
equivalent to divisibility of `n` by `p`.

Natural language proof: Fix a prime `p` and a natural number `n`. Suppose
first that `p` divides `n * n`. Mathlib's `pPrime.dvd_mul` says that `p`
divides the first or second factor; both factors are `n`, so either case
gives `p ∣ n`. Conversely, if `p ∣ n`, multiplying `n` by another `n` keeps
the product divisible by `p`. These are the two directions of the equivalence.
-/

theorem workshop_prime_divides_square_iff :
    ∀ p n : ℕ, Nat.Prime p → (p ∣ n * n ↔ p ∣ n) := by
  intro p n pPrime
  constructor
  · intro pDivSquare
    have pChoice : p ∣ n ∨ p ∣ n := by
      exact (Nat.Prime.dvd_mul pPrime).mp pDivSquare
    rcases pChoice with pDiv | pDiv
    · exact pDiv
    · exact pDiv
  · intro pDiv
    exact dvd_mul_of_dvd_left pDiv n

/-
### 4. The square root of two is irrational

Problem statement: No two coprime natural numbers `m` and `n` satisfy
`m² = 2n²`. A rational square root of 2 could be written as a fraction
`m/n` in lowest terms, so this is the key arithmetic form of the familiar
irrationality theorem.

Natural language proof: Suppose coprime `m` and `n` satisfy the equation.
Then 2 divides `m²`, so theorem 4 shows that 2 divides `m`. Write
`m = 2k`. Substituting gives `n² = 2k²`, so 2 also divides `n²`, and
theorem 4 shows that 2 divides `n`. Thus 2 divides `gcd(m,n)`. But
coprimality says this gcd is 1, and 2 cannot divide 1: a contradiction.
-/

theorem workshop_sqrt_two_irrational :
    ∀ m n : ℕ, Nat.Coprime m n → m * m ≠ 2 * (n * n) := by
  intro m n pCoprime pEq
  have pPrime2 : Nat.Prime 2 := by norm_num
  have pDivSquareM : 2 ∣ m * m := by
    rw [pEq]
    use n * n
  have pDivM : 2 ∣ m := by
    have := workshop_prime_divides_square_iff 2 m pPrime2
    exact this.mp pDivSquareM
  have pDivSquareN : 2 ∣ n * n := by
    obtain ⟨k, pMk⟩ := pDivM
    use k * k
    rw [pMk] at pEq
    linarith
  have pDivN : 2 ∣ n := by
    have := workshop_prime_divides_square_iff 2 n pPrime2
    exact this.mp pDivSquareN
  have pDivGcd : 2 ∣ Nat.gcd m n := by
    exact Nat.dvd_gcd pDivM pDivN
  have pGcd : Nat.gcd m n = 1 := by
    exact pCoprime
  rw [pGcd] at pDivGcd
  norm_num at pDivGcd

/-
### 5. Infinitely many rationals lie in every rational interval

Problem statement: If rational numbers `a < b`, one can construct a
different rational number inside `(a, b)` for every natural number.

Natural language proof: For each `n`, take
`f(n) = a + (b - a)/(n + 2)`. The fraction added to `a` is positive
because `b - a > 0`. It is smaller than `b - a` because `n + 2 > 1`,
so `a < f(n) < b`. To see that all these points are distinct, suppose
`f(i) = f(j)`. Subtract `a` and cross-multiply the nonzero denominators.
Cancelling the positive factor `b - a` leaves `j + 2 = i + 2`, hence
`i = j`. Thus `f` lists infinitely many distinct points of the interval.
-/

theorem workshop_infinitely_many_rationals_in_interval :
    ∀ a b : ℚ, a < b →
      ∃ f : ℕ → ℚ,
        (∀ n, a < f n ∧ f n < b) ∧ f.Injective := by
  intro a b pLess
  let f : ℕ → ℚ := fun n => a + (b - a) / ((n : ℚ) + 2)
  use f
  constructor
  · intro n
    dsimp [f]
    have pDiff : 0 < b - a := by linarith
    have pDen : 0 < (n : ℚ) + 2 := by linarith
    have pN : 0 ≤ (n : ℚ) := Nat.cast_nonneg n
    have pDenOne : 1 < (n : ℚ) + 2 := by linarith
    constructor
    · have pDivPos : 0 < (b - a) / ((n : ℚ) + 2) := div_pos pDiff pDen
      linarith
    · have pDivLt : (b - a) / ((n : ℚ) + 2) < b - a := by
        apply (div_lt_iff₀ pDen).mpr
        have := Rat.mul_lt_mul_of_pos_left pDenOne pDiff
        linarith
      linarith
  · unfold Function.Injective
    intro i j pEq
    dsimp [f] at pEq
    have pi : ((i : ℚ) + 2) ≠ 0 := by linarith
    have pj : ((j : ℚ) + 2) ≠ 0 := by linarith
    have pDiff : b - a ≠ 0 := by linarith
    have pDivEq : (b - a) / ((i : ℚ) + 2) =
        (b - a) / ((j : ℚ) + 2) := by linarith
    have pCross := (div_eq_div_iff pi pj).mp pDivEq
    have pDenEq : ((j : ℚ) + 2) = ((i : ℚ) + 2) := by
      exact mul_left_cancel₀ pDiff pCross
    have pCasts : (i : ℚ) = (j : ℚ) := by linarith
    exact_mod_cast pCasts

/-
### 6. Cantor's diagonal theorem for natural-number predicates

Problem statement: No sequence can list every property of natural
numbers. Here `ℕ → Prop` is a property: it assigns each natural number
a proposition, such as "this number is even." A function
`f : ℕ → (ℕ → Prop)` is a proposed numbered list of all such properties.

Natural language proof: Given any proposed list `f`, define a new
property `S` by saying that `S(n)` holds exactly when `f(n)` does *not*
hold at `n`. If `S` were the `n`th property on the list, then evaluating
both at `n` would say `f(n)(n)` holds exactly when it does not hold.
If it holds, this equivalence says it does not; if it does not, the
equivalence says it does. Either way is impossible. Hence `S` is absent
from the list, so no list can contain every such property.
-/

theorem workshop_diagonal :
    ∀ f : ℕ → (ℕ → Prop), ∃ S : ℕ → Prop, ∀ n : ℕ, f n ≠ S := by
  intro f
  let S : ℕ → Prop := fun n => ¬ f n n
  use S
  intro n pEq
  have pAtEq := congrArg (fun g : ℕ → Prop => g n) pEq
  unfold S at pAtEq
  have pAt : f n n ↔ ¬ f n n := iff_of_eq pAtEq
  have pEm := Classical.em (f n n)
  rcases pEm with pP | pN
  · have := pAt.mp pP
    exact this pP
  · have := pAt.mpr pN
    exact pN this

/-
### 7. The two-dimensional Cauchy-Schwarz inequality

Problem statement: For real numbers `a`, `b`, `c`, and `d`,
`(ac + bd)² ≤ (a² + b²)(c² + d²)`, with equality exactly when
`ad = bc`.

Natural language proof: Expand both sides and subtract. The difference
between the right and left sides is `(ad - bc)²`, which is nonnegative.
This proves the inequality. Equality holds precisely when that square
is zero, and over the reals this happens precisely when `ad - bc = 0`,
or equivalently `ad = bc`. Lean's `ring` tactic verifies the expansion.
-/

theorem workshop_cauchy_schwarz (a b c d : ℝ) :
    (a * c + b * d) ^ 2 ≤ (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) ∧
    ((a * c + b * d) ^ 2 = (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) ↔
      a * d = b * c) := by
  have pIdentity :
      (a ^ 2 + b ^ 2) * (c ^ 2 + d ^ 2) =
        (a * c + b * d) ^ 2 + (a * d - b * c) ^ 2 := by ring
  constructor
  · rw [pIdentity]
    exact le_add_of_nonneg_right (sq_nonneg (a * d - b * c))
  · rw [pIdentity]
    constructor
    · intro pEq
      have pZero : (a * d - b * c) ^ 2 = 0 := by linarith
      nlinarith
    · intro pCollinear
      have pZero : a * d - b * c = 0 := sub_eq_zero.mpr pCollinear
      rw [pZero]
      ring

/-
### 8. Existence and uniqueness of a nonnegative square root

Problem statement: Every nonnegative real number has exactly one
nonnegative real square root.

Natural language proof: Fix `x ≥ 0`. Choose `Real.sqrt x`; Mathlib's
`Real.sqrt_nonneg` says it is nonnegative, and `Real.sq_sqrt` says that
its square is `x`. Now suppose another nonnegative number `y` also
has square `x`. Mathlib's `Real.sqrt_eq_iff_mul_self_eq` says that, for
nonnegative `x` and `y`, `Real.sqrt x = y` exactly when `x = y * y`.
The assumed square equation gives this equality, so `y = Real.sqrt x`.
-/

theorem workshop_square_root_unique :
    ∀ x : ℝ, 0 ≤ x → ∃! y : ℝ, 0 ≤ y ∧ y * y = x := by
  intro x pxNonneg
  use Real.sqrt x
  constructor
  · constructor
    · exact Real.sqrt_nonneg x
    · exact Real.mul_self_sqrt pxNonneg
  · intro y py
    obtain ⟨pyNonneg, pySquare⟩ := py
    have pImp := (Real.sqrt_eq_iff_mul_self_eq pxNonneg pyNonneg).mpr
    have pGoal := pImp (Eq.symm pySquare)
    exact (Eq.symm pGoal)

/-
### 9. A product of sums of two squares is another such sum

Problem statement: If each of two integers is a sum of two squares,
then their product is also a sum of two squares.

Natural language proof: Extract a pair of squares representing the first
number and another pair representing the second. If the two pairs are
`(x, y)` and `(u, v)`, use `xu - yv` and `xv + yu` as the new pair. The
Brahmagupta--Fibonacci identity
`(x² + y²)(u² + v²) = (xu - yv)² + (xv + yu)²`
shows that their squares sum to the product. Lean's `ring` tactic checks
the polynomial identity.
-/

theorem workshop_two_square_products
    (a b : ℤ)
    (pRepresentations :
      (∃ x y : ℤ, a = x ^ 2 + y ^ 2) ∧
      (∃ u v : ℤ, b = u ^ 2 + v ^ 2)) :
    ∃ r s : ℤ, a * b = r ^ 2 + s ^ 2 := by
  obtain ⟨pa, pb⟩ := pRepresentations
  obtain ⟨x, y, pA⟩ := pa
  obtain ⟨u, v, pB⟩ := pb
  use x * u - y * v, x * v + y * u
  rw [pA, pB]
  ring
