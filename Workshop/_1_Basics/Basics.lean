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
## 3. Proposition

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
The connectives already let us state substantial mathematics without introducing any new
Lean constructions. Here is the destination of the next workshop file: there is no largest
prime number. Read the statement from the outside in: “for every bound, there exists a
larger prime.” We are only reading it for now, not proving it.
-/

#check ∀ bound : ℕ, ∃ p : ℕ, p > bound ∧ Nat.Prime p

/-
A note on how to read the symbols. Precedence, from tightest to loosest, is:
`¬`, then `∧`, then `∨`, then `→`, then `↔`. For example,
`¬ n = 0 ∧ n < 10 → n ≤ 9` means `((¬ n = 0) ∧ n < 10) → n ≤ 9`.
When in doubt, add brackets. They never hurt.

Also, `→` associates to the *right*: `n > 10 → n > 5 → n > 0` means
`n > 10 → (n > 5 → n > 0)`. You will see this shape constantly.
-/
