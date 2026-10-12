/-
# Introduction to Lean: propositions

We'll **translate mathematical sentences** into Lean and give statements reusable
names with `def`. We will study proofs in the next lesson.

| Symbol | Input   | Meaning                  |
|--------|---------|--------------------------|
| ℕ      | \N      | Natural numbers          |
| ℤ      | \Z      | Integers                 |
| ℚ      | \Q      | Rational numbers         |
| ≤      | \le     | Less than or equal to    |
| ≥      | \ge     | Greater than or equal to |
| ≠      | \ne     | Not equal to             |
| ∧      | \and    | And                      |
| ∨      | \or     | Or (including both)      |
| ¬      | \not    | Not                      |
| →      | \to     | Implies                  |
| ↔      | \iff    | If and only if           |
| ∀      | \forall | For all                  |
| ∃      | \exists | There exists             |

Type a shortcut, then press Tab or Space. As in Basics, put your cursor on a
`#check` command to see its output in the Infoview.
-/

import Mathlib.Data.Rat.Defs

/-! ## 1. Mathematical statements and `Prop` -/

/-
A **proposition** is a statement that can be true or false. In Lean, propositions
have type `Prop`. Both statements below are propositions, even though the
second is false. `#check` checks their **types**; it does not establish their *truth*.
-/
#check ((2 : ℕ) < 3)              -- Prop
#check ((5 : ℕ) < 2)              -- Prop
#check Prop                       -- Type

/-
Lean also has the propositions `True` and `False`, meaning a statement that
always holds and one that never holds. Both still have type `Prop`.
-/
#check True                       -- Prop
#check False                      -- Prop

/-! ### From expressions to comparisons -/

/-
The **expression** `2 + 3` gives a number. The **statement** `2 + 3 = 5` says something
about that number. Adding the equality changes the type from `ℤ` to `Prop`.
-/
#check ((2 : ℤ) + 3)              -- ℤ
#check ((2 : ℤ) + 3 = 5)          -- Prop

-- "The square of -3 is not -9."
#check ((-3 : ℤ) ^ 2 ≠ -9)        -- Prop

/-
"Three quarters is less than one." Use `ℚ` so that the fraction is exact.
The **number system** is part of the statement: division in `ℕ` means something
different from division in `ℚ`.
-/
#check ((3 / 4 : ℚ) < 1)          -- Prop
#check ((7 / 2 : ℕ) = 3)          -- Prop
#check ((7 / 2 : ℚ) = 3)          -- Prop

/-
For a statement depending on an integer `n`, we can write a function whose
output is a proposition. Each input gives a statement about that integer.
We'll give such functions names in section 5.
-/
#check (fun n : ℤ ↦ n + 1 = 3)    -- ℤ → Prop

/-! ## 2. Combining statements -/

/-
In the patterns below, `P` and `Q` stand for propositions.
The **connectives** join statements, so their inputs must themselves be propositions.
For instance, use `2 < 3 ∧ 3 < 5`, rather than joining bare numbers.
The numbers in this section use Lean's default type `ℕ`.
-/

/-! ### And: `P ∧ Q` -/

/-
"Two is less than three, *and* three is less than five."
The **conjunction** `P ∧ Q` says that *both* statements hold.
-/
#check (2 < 3 ∧ 3 < 5)            -- Prop

/-! ### Or: `P ∨ Q` -/

/-
"Two is less than three *or* less than five."
Lean's `∨` includes the possibility that *both* statements hold, as they do here.
It does not mean "*exactly one*".
-/
#check (2 < 3 ∨ 2 < 5)            -- Prop

/-! ### Not: `¬ P` -/

/-
"*It is not the case that* five is less than two."
Put parentheses around the statement being negated so its **scope** is clear.
-/
#check (¬ (5 < 2))                -- Prop

/-
"Two is neither three nor four."
Here the negation applies to the **whole disjunction**, not just its first part.
-/
#check (¬ (2 = 3 ∨ 2 = 4))        -- Prop

/-! ### If ... then: `P → Q` -/

/-
"*If* three is less than five, *then* three is at most five."
With propositions on both sides, the arrow `→` means **implication**.
An implication *does not assert* that its hypothesis `P` holds.
-/
#check (3 < 5 → 3 ≤ 5)            -- Prop
#check (5 < 3 → 5 ≤ 3)            -- Prop

/-
"P *only if* Q" means `P → Q`: `Q` is a **necessary condition** for `P`.
"P *if* Q" means `Q → P`. Watch the direction when translating these phrases.
-/

/-! ### If and only if: `P ↔ Q` -/

/-
"Three is less than five *if and only if* five is greater than three."
The **equivalence** `P ↔ Q` states *both directions*, `P → Q` and `Q → P`.
This is a logical connective; `:=` instead introduces the body of a definition.
-/
#check (3 < 5 ↔ 5 > 3)            -- Prop

/-! ## 3. Quantifiers -/

/-
The **quantifier** `∀` expresses "*for all*". Write the variable and its type before
the comma, then the statement about it. In `∀ n : ℤ, n ^ 2 ≥ 0`, the variable
`n` ranges over all integers and is available throughout the statement after
the comma. The whole expression is a proposition.
-/
#check (∀ n : ℤ, n ^ 2 ≥ 0)       -- Prop

/-
The quantifier `∃` expresses "*there exists*". "There is an integer whose square
is nine" becomes the statement below.
-/
#check (∃ n : ℤ, n ^ 2 = 9)       -- Prop

/-
"For all integers `a` and `b`, changing their order does not change their sum."
We can group variables of the same type, just as in function definitions.
-/
#check (∀ a b : ℤ, a + b = b + a) -- Prop

/-
"*There is* a largest natural number."
First choose a natural number `m`, then say that every natural number `n`
is at most `m`. This is a valid proposition, even though it is false.
-/
#check (∃ m : ℕ, ∀ n : ℕ, n ≤ m) -- Prop

/-! ## 4. Scope, restrictions, and quantifier order -/

/-! ### Restricting "for all" and "there exists" -/

/-
"Every *positive* rational number has a positive reciprocal."
Quantify over all rationals, then use `→` to restrict the claim to positive ones.
The sentence says what happens if the input is positive; it does not say that
every rational number is positive.
-/
#check (∀ x : ℚ, 0 < x → 0 < 1 / x) -- Prop

/-
"There is a positive integer whose square is nine."
Here we need `∧`: the chosen integer must satisfy **both requirements**.
Using `→` would only require its square to be nine if it happened to be positive.
-/
#check (∃ n : ℤ, 0 < n ∧ n ^ 2 = 9) -- Prop

/-
Compare these readings. Both expressions have type `Prop`, but they say
different things. A type check *cannot tell us* whether we translated a sentence
correctly; we also need to read the statement we wrote.
-/

-- "Every positive integer has a nonnegative square."
#check (∀ n : ℤ, 0 < n → 0 ≤ n ^ 2) -- Prop

-- "Every integer is positive and has a nonnegative square."
#check (∀ n : ℤ, 0 < n ∧ 0 ≤ n ^ 2) -- Prop

/-! ### The order of quantifiers matters -/

/-
"There is *one* natural number that bounds every natural number."
The choice of `m` is made before `n`, so the **same** `m` must work for all `n`.
-/
#check (∃ m : ℕ, ∀ n : ℕ, n ≤ m) -- Prop

/-
"Every natural number has some natural number at least as large as it."
Now `m` is chosen after `n`, so it may **depend on** `n`. Swapping the quantifiers
changes the statement, even though the inequality stays the same.
-/
#check (∀ n : ℕ, ∃ m : ℕ, n ≤ m) -- Prop

/-! ### Negation and its scope -/

/-
"*Not every* integer is nonnegative" and "*Every* integer is *not* nonnegative"
say different things. In the first, we negate the universal statement.
In the second, the negation is **inside** the quantifier.
-/
#check (¬ (∀ n : ℤ, 0 ≤ n))       -- Prop
#check (∀ n : ℤ, ¬ (0 ≤ n))       -- Prop

/-
"There is *no* largest natural number."
Negate the whole statement that a largest natural number exists.
-/
#check (¬ (∃ m : ℕ, ∀ n : ℕ, n ≤ m)) -- Prop

/-
"No integer has square equal to minus one."
We can say that such an integer does not exist, or say that every integer's
square differs from minus one. Both express this sentence.
-/
#check (¬ (∃ n : ℤ, n ^ 2 = -1)) -- Prop
#check (∀ n : ℤ, n ^ 2 ≠ -1)     -- Prop

/-! ### Grouping assumptions -/

/-
"For all integers `a`, `b`, and `c`, if `a ≤ b` and `b ≤ c`, then `a ≤ c`."
We can combine the assumptions with `∧`, or write successive implications.
As before, `P → Q → R` means `P → (Q → R)`.
Keep parentheses around mixed connectives until their grouping is familiar.
-/
#check (∀ a b c : ℤ, (a ≤ b ∧ b ≤ c) → a ≤ c) -- Prop
#check (∀ a b c : ℤ, a ≤ b → b ≤ c → a ≤ c) -- Prop

/-! ## 5. Defining propositions, predicates, and relations -/

/-! ### Naming a complete statement -/

/-
Use `def Name : Prop := statement` to give a proposition a name.
This **names** the statement; it does not assert that the statement is *true*.
Here `:=` supplies the body of the definition, just as it did for functions.
-/
def ExistsLargestNatural : Prop :=
  ∃ m : ℕ, ∀ n : ℕ, n ≤ m

#check ExistsLargestNatural       -- Prop
#check (¬ ExistsLargestNatural)   -- Prop
#print ExistsLargestNatural

/-! ### Predicates: statements with an input -/

/-
"The integer `n` is even" depends on `n`. We express it by saying that `n`
is twice some integer. A function returning `Prop` is called a **predicate**.
Its output is a statement about the input, rather than a computed truth value.
-/
def IsEvenInt (n : ℤ) : Prop :=
  ∃ k : ℤ, n = 2 * k

#check IsEvenInt                  -- ℤ → Prop
#check IsEvenInt 6                -- Prop
#check IsEvenInt 7                -- Prop

/-
The **parameter form** above and the **lambda form** below define the same predicate.
For each integer input, they produce the same statement about that integer.
-/
def IsEvenIntLambda : ℤ → Prop :=
  fun n ↦ ∃ k : ℤ, n = 2 * k

#check IsEvenIntLambda            -- ℤ → Prop
#check IsEvenIntLambda (-4)        -- Prop

/-! ### Relations: statements with several inputs -/

/-
"The integer `a` divides the integer `b`" means that `b` is `a` times some integer.
A predicate with two inputs is called a **binary relation**. The **input order** matters:
`DividesInt 2 6` says that `2` divides `6`, whereas `DividesInt 6 2` says the reverse.
-/
def DividesInt (a b : ℤ) : Prop :=
  ∃ k : ℤ, b = a * k

#check DividesInt                 -- ℤ → ℤ → Prop
#check DividesInt 2               -- ℤ → Prop
#check DividesInt 2 6             -- Prop
#check DividesInt 6 2             -- Prop

/-! ## 6. Building statements from named predicates -/

/-
"Every even integer stays even when we add two."
The definition lets us write the statement without repeating its existential
formula. The quantified integer is the input to the predicate on each side.
-/
#check (∀ n : ℤ, IsEvenInt n → IsEvenInt (n + 2)) -- Prop

-- "An integer is even if and only if it is divisible by two."
#check (∀ n : ℤ, IsEvenInt n ↔ DividesInt 2 n) -- Prop

/-
"If `a` divides `b` and `b` divides `c`, then `a` divides `c`."
Quantify over all three integers, then combine the two assumptions.
-/
#check (∀ a b c : ℤ, (DividesInt a b ∧ DividesInt b c) → DividesInt a c) -- Prop

/-! ### A predicate can be an input too -/

/-
"There is an integer satisfying the property `P`."
Here the input is **itself a predicate** `ℤ → Prop`. The output says that the
property holds for at least one integer. Supply a lambda expression to choose
the property, just as we supplied numerical functions in Basics.
-/
def HasIntegerSolution (P : ℤ → Prop) : Prop :=
  ∃ n : ℤ, P n

#check HasIntegerSolution         -- (ℤ → Prop) → Prop
#check HasIntegerSolution (fun n ↦ n ^ 2 = 4) -- Prop
#check HasIntegerSolution (fun n ↦ n ^ 2 = -1) -- Prop

/-! ### Properties of functions -/

/-
A rational-valued sequence has type `ℕ → ℚ`. "The sequence `f` is **nondecreasing**"
means that whenever one index is at most another, the corresponding values
are in the same order. This definition takes a function and returns a proposition.
-/
def IsNondecreasing (f : ℕ → ℚ) : Prop :=
  ∀ m n : ℕ, m ≤ n → f m ≤ f n

#check IsNondecreasing            -- (ℕ → ℚ) → Prop
#check IsNondecreasing (fun n ↦ (n : ℚ) ^ 2) -- Prop
#check IsNondecreasing (fun n ↦ 1 / ((n : ℚ) + 1)) -- Prop

/-
"The sequence `f` is **bounded above**."
There must be **one** rational bound `M` that works for all indices `n`.
Put `∃ M` before `∀ n` so the bound cannot depend on the index.
-/
def IsBoundedAbove (f : ℕ → ℚ) : Prop :=
  ∃ M : ℚ, ∀ n : ℕ, f n ≤ M

#check IsBoundedAbove             -- (ℕ → ℚ) → Prop
#check IsBoundedAbove (fun n ↦ 1 / ((n : ℚ) + 1)) -- Prop

/-
"There is a rational-valued sequence that is both nondecreasing and bounded above."
We can quantify over functions too. Here the same sequence `f` must satisfy
**both properties**, which we express using `∧`.
-/
#check (∃ f : ℕ → ℚ, IsNondecreasing f ∧ IsBoundedAbove f) -- Prop

/-!
## 7. Exercises

For exercises 1–9, translate each sentence into a Lean proposition and use
`#check` to check its type. For exercises 10–13, compare the proposed translations.
For exercises 14–18 and 20, write definitions with `def` and check their types.
Exercise 19 asks you to read a statement involving a function.
Remember that a type check confirms the expression is a proposition, not that
it is *true* or that it *matches the intended sentence*.
-/

/-
1. "Every integer has a nonnegative square, and every integer has a
   nonnegative fourth power." Write this as one proposition. Then write
   another version using a **single quantifier** and an `∧` inside it.
-/

/-
2. "There is an integer whose cube is `-8` and whose square is `4`."
   Make sure the **same integer** satisfies both conditions.
-/

/-
3. "There is a positive integer whose square is less than `10`."
   Include positivity as a condition on the chosen integer.
-/

/-
4. "An integer's square is zero if and only if the integer itself is zero."
   State this for all integers.
-/

/-
5. "Every rational number strictly between `0` and `1` has square less than `1`."
   Combine the two restrictions on the rational number before the implication.
-/

/-
6. "For all integers `n`, either `n` or `n + 1` is even."
   Use `IsEvenInt` in your translation.
-/

/-
7. Translate both sentences, paying attention to the direction of implication:

- "An integer is even *only if* its square is even."
- "An integer is even *if* its square is even."

   Then combine the two directions into a statement using `↔`.
-/

/-
8. "There is no smallest integer."
   First write the statement that a smallest integer exists, then negate it.
-/

/-
9. "Every rational number has a larger rational number."
   The larger number may *depend on* the original one.
-/

/-
10. Which expression says "There is a positive integer whose square is `9`"?
    Read both expressions in words and use `#check` to check their types.

- `∃ n : ℤ, 0 < n ∧ n ^ 2 = 9`
- `∃ n : ℤ, 0 < n → n ^ 2 = 9`
-/

/-
11. Match each sentence to its formal statement. Does the choice of the
    integer being added depend on the original integer?

- "For all integers `x`, there is an integer we can add to `x` to get zero."
- "There is *one* integer we can add to every integer to get zero."

- `∃ y : ℤ, ∀ x : ℤ, x + y = 0`
- `∀ x : ℤ, ∃ y : ℤ, x + y = 0`
-/

/-
12. Which expression says "*Not every* integer is the square of an integer"?
    Translate the other expression into a different sentence.

- `¬ (∀ n : ℤ, ∃ k : ℤ, n = k ^ 2)`
- `∀ n : ℤ, ¬ (∃ k : ℤ, n = k ^ 2)`
-/

/-
13. Someone translates "Every positive integer has a positive square" as
    `∀ n : ℤ, 0 < n ∧ 0 < n ^ 2`. The expression has type `Prop`, but it says
    more than the sentence does. Replace **one connective** to correct it,
    then check the corrected expression's type.
-/

/-
14. Define `IsOddInt : ℤ → Prop` to say that its input is `2 * k + 1` for some
    integer `k`. Write both parameter form and lambda form, using the name
    `IsOddIntLambda` for the latter. Check both definitions and their
    applications to `-3` and `4`.
-/

/-
15. Define `IsCommonDivisorInt` with integer inputs `d`, `a`, and `b` to say
    that `d` divides both `a` and `b`. Reuse `DividesInt`.
    Predict and check the types after supplying just `2`, then `2` and `6`,
    then all three inputs `2`, `6`, and `10`.
-/

/-
16. Define `IsLeastNaturalWith` with inputs `P : ℕ → Prop` and `m : ℕ` to say
    that `m` is the least natural number satisfying `P`.
    Require both that `P m` holds and that `m` is at most every natural number
    satisfying `P`. Check the type after supplying `fun n : ℕ ↦ 5 ≤ n`.
-/

/-
17. Define `IsUpperBoundInt` with inputs `u : ℤ` and `P : ℤ → Prop` to say
    that every integer satisfying `P` is at most `u`.
    Check the types after supplying `2`, then both `2` and the predicate
    `fun n : ℤ ↦ n ^ 2 = 4`.
-/

/-
18. Define `HasIntegerRoot` with input `f : ℤ → ℤ` to say that `f` takes
    the value `0` at some integer. Check its type and its applications to
    `fun n : ℤ ↦ n ^ 2 - 4` and `fun n : ℤ ↦ n ^ 2 + 1`.
-/

/-
19. Which sentence matches the proposition below?

`∀ f : ℕ → ℚ, IsBoundedAbove f → ¬ (∀ n : ℕ, f n < f (n + 1))`

- "Every bounded-above rational-valued sequence *fails* to increase strictly
   at *every* step."
- "Every bounded-above rational-valued sequence *never* increases strictly
   at *any* step."

    Identify where the two readings place the negation relative to `∀ n`.
-/

/-
20. Define `HasLargestValue` with input `f : ℕ → ℚ` to mean "The sequence `f`
    has a **largest term**." Say that there is an index `m : ℕ` such that
    `f n ≤ f m` for all indices `n : ℕ`. The largest value must be a term
    `f m` of the sequence; an upper bound that is *never attained* is not enough.
    Check its type and its applications to `fun n : ℕ ↦ 1 / ((n : ℚ) + 1)`
    and `fun n : ℕ ↦ (n : ℚ) / ((n : ℚ) + 1)`.
-/
