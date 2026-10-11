/-
# Introduction to Lean: basics

You can type familiar mathematical symbols directly in the Lean editor.
Use the shortcuts below, then press Tab or Space to insert the symbol.

| Symbol | Input    | Meaning                         |
|--------|----------|---------------------------------|
| ℕ      | \N       | Natural numbers (Nat)           |
| ℤ      | \Z       | Integers (Int)                  |
| ℚ      | \Q       | Rational numbers (Rat)          |
| →      | \to      | Function type                   |
| ↦      | \mapsto  | Maps an argument to a value     |
| ≤      | \le      | Less than or equal to           |
| ≠      | \ne      | Not equal to                    |

As you work through the examples, put your cursor on a command's line to see
its output in the Lean Infoview. Try changing a few inputs as you go.
For your own notes, use `--` for a line comment or `/- ... -/` for a block comment.
-/

import Mathlib.Data.Rat.Defs

/-! ## 1. Checking types and evaluating values -/

/-
Start with these two commands: `#check` tells us what kind of object we have,
and `#eval` works out its value. Here, 42 is a natural number.
-/
#check 42                         -- ℕ
#eval 42                          -- 42

/-
Our familiar number systems are types in Lean. The natural numbers start at 0.
Checking the number systems themselves gives `Type` in each case.
-/
#check ℕ                          -- Type
#check ℤ                          -- Type
#check ℚ                          -- Type

/-
We can tell Lean which type to use by writing `(expression : type)`.
Here we ask for an integer, so negative values are allowed.
-/
#check (-7 : ℤ)                   -- ℤ
#eval (-7 : ℤ)                    -- -7

-- Working in ℚ lets us keep fractions exactly, as we would on paper.
#check (3 / 4 : ℚ)                -- ℚ
#eval (3 / 4 : ℚ)                 -- 3 / 4

/-
For text, use double quotes around a string and single quotes around a character.
The `++` below joins two strings together.
-/
#check "Lean"                     -- String
#eval "Lean"                      -- "Lean"
#eval "Hello, " ++ "Lean!"        -- "Hello, Lean!"
#check 'L'                        -- Char
#eval 'L'                         -- 'L'

/-! ## 2. Arithmetic expressions -/

/-
If we don't specify a type, Lean uses ℕ for whole-number calculations like these.
The usual rules for brackets, multiplication, and powers apply.
-/
#check 2 + 3 * 4                  -- ℕ
#eval 2 + 3 * 4                   -- 14: multiplication comes first
#eval (2 + 3) * 4                 -- 20: parentheses change the order
#eval 2 ^ 5                       -- 32: `^` is exponentiation
#eval 17 / 5                      -- 3: natural-number division discards the remainder
#eval 17 % 5                      -- 2: `%` gives the remainder

/-
Pay attention to the number system: the same expression can give different results.
In ℕ, 2 - 5 must still be a natural number, so it becomes 0. In ℤ, we get -3.
-/
#eval (2 : ℕ) - 5                 -- 0: subtraction in ℕ stops at zero
#eval (2 : ℤ) - 5                 -- -3: ℤ allows negative results
#eval (7 : ℤ) / 2                 -- 3: division in ℤ returns an integer
#eval (7 : ℚ) / 2                 -- 7 / 2: exact rational division

/-
For division in ℤ, Lean chooses a nonnegative remainder (Euclidean division).
For -7 divided by 3, this means a quotient of -3 and a remainder of 2.
-/
#eval (-7 : ℤ) / 3                -- -3
#eval (-7 : ℤ) % 3                -- 2, since -7 = (-3) * 3 + 2

/-
The zeros and integer quotients above come from the arithmetic of the chosen type.
`#eval` simply reports the result. There is no fixed size limit for ℕ or ℤ,
so large numbers work too, as long as the computer has enough memory.
-/
#eval (100000000000000000000 : ℕ) + 1 -- 100000000000000000001
#eval (-100000000000000000000 : ℤ) - 1 -- -100000000000000000001

/-
Division by zero may surprise you: Lean returns 0 in ℕ, ℤ, and ℚ.
This convention gives division a value for every input, making it a total function.
-/
#eval (7 : ℕ) / 0                 -- 0
#eval (7 : ℤ) / 0                 -- 0
#eval (7 : ℚ) / 0                 -- 0

/-
We still need the usual nonzero assumption when cancelling in ℚ.
Dividing by 2 and multiplying by 2 gets us back to 7; doing the same with 0 doesn't.
-/
#eval ((7 : ℚ) / 2) * 2           -- 7
#eval ((7 : ℚ) / 0) * 0           -- 0

/-
Sometimes we already have a value in ℕ and want to use it in ℤ or ℚ.
Writing the new type outside the old one asks Lean to convert it: this is a cast.
The value stays 7, but we can now use the arithmetic of the new number system.
-/
#check ((7 : ℕ) : ℤ)              -- ℤ: Lean inserts a coercion from ℕ to ℤ
#eval ((7 : ℕ) : ℤ)               -- 7
#eval ((7 : ℕ) : ℚ) / 2           -- 7 / 2: cast before dividing
#eval ((-3 : ℤ) : ℚ) / 2          -- -3 / 2: cast from ℤ to ℚ

/-
The order matters here. If we divide in ℕ first, we have already lost the remainder
by the time we cast to ℚ. Put `: ℕ` on the whole inner expression to make sure
the calculation happens there. The subtraction examples show the same issue.
-/
#eval ((7 / 2 : ℕ) : ℚ)           -- 3: division happened in ℕ first
#eval ((2 : ℕ) : ℤ) - 5           -- -3: cast before subtracting
#eval ((2 - 5 : ℕ) : ℤ)           -- 0: subtraction happened in ℕ first

/-! ## 3. Functions and function types -/

/-
The familiar arrow notation appears in function types: `A → B` takes an input
in `A` and returns an output in `B`. Write `fun n ↦ ...` to describe the function.
This one sends `n` to `n + 1`. `#eval` can compute the output on an input.
-/
#check (fun n : ℕ ↦ n + 1)       -- ℕ → ℕ
#eval (fun n : ℕ ↦ n + 1) 4      -- 5

/-
To apply a function, put its input after a space: `f x`.
Use parentheses around a negative input so Lean doesn't read it as subtraction.
-/
#check (fun n : ℤ ↦ n ^ 2)       -- ℤ → ℤ
#eval (fun n : ℤ ↦ n ^ 2) (-3)   -- 9

-- String.length is an existing function: it counts the characters in a string.
#check String.length              -- String → ℕ
#eval String.length "Lean"        -- 4

/-
We can give a function two inputs. Lean reads `ℕ → ℕ → ℕ` as `ℕ → (ℕ → ℕ)`:
after we supply the first input, we still have a function waiting for the second input.
-/
#check (fun a b : ℕ ↦ a + b)     -- ℕ → ℕ → ℕ
#check (fun a b : ℕ ↦ a + b) 3   -- ℕ → ℕ (one argument still needed)
#eval (fun a b : ℕ ↦ a + b) 3 4  -- 7

-- Here is the function x ↦ x / 2 on ℚ. Try it on an integer and on a fraction.
#check (fun x : ℚ ↦ x / 2)          -- ℚ → ℚ
#eval (fun x : ℚ ↦ x / 2) 7         -- 7 / 2
#eval (fun x : ℚ ↦ x / 2) (3 / 4)   -- 3 / 8

/-! ### Functions as inputs -/

/-
Functions are values in Lean too, so we can pass one to another function.
Here the input `f` has type `ℕ → ℕ`, and the outer function applies `f` to 3.
The parentheses in `(ℕ → ℕ) → ℕ` tell us that the input is itself a function.
-/
#check (fun f : ℕ → ℕ ↦ f 3)     -- (ℕ → ℕ) → ℕ

/-
To evaluate this, supply a function for f. Passing n ↦ n² gives 3² = 9;
passing n ↦ n + 1 gives 3 + 1 = 4.
-/
#eval (fun f : ℕ → ℕ ↦ f 3) (fun n : ℕ ↦ n ^ 2) -- 9
#eval (fun f : ℕ → ℕ ↦ f 3) (fun n : ℕ ↦ n + 1) -- 4

/-! ## 4. Definitions: giving functions names -/

/-
So far, we've written functions using `fun`. With `def`, we can give a function
a name and use it again without rewriting its formula. Here we use the parameter
form: squareInt is the name, n is an integer input, and the output is an integer.
The symbol `:=` introduces the formula Lean uses to compute the output.
-/
def squareInt (n : ℤ) : ℤ := n ^ 2

#check squareInt                  -- ℤ → ℤ
#eval squareInt (-3)              -- 9
#eval squareInt 5                 -- 25

/-
We can also use the lambda form: write the whole function type after the name,
then use `fun` for the formula. This describes the same squaring function as
the parameter form above. We'll compare these forms in the subsection below.
-/
def squareIntLambda : ℤ → ℤ := fun n ↦ n ^ 2

#check squareIntLambda            -- ℤ → ℤ
#eval squareIntLambda (-3)        -- 9

/-
Once a function has a name, we can use it in another definition.
Here we square n and add 1. We can also feed the result into squareInt again.
-/
def squarePlusOne (n : ℤ) : ℤ := squareInt n + 1

#check squarePlusOne              -- ℤ → ℤ
#eval squarePlusOne (-3)          -- 10
#eval squareInt (squarePlusOne 2) -- 25

/-
For two inputs of the same type, we can write `(a b : ℚ)` together.
As before, giving just one input leaves a function waiting for the second.
-/
def averageRat (a b : ℚ) : ℚ := (a + b) / 2

#check averageRat                 -- ℚ → ℚ → ℚ
#check averageRat (1 / 3)         -- ℚ → ℚ
#eval averageRat (1 / 3) (2 / 3)  -- 1 / 2

/-
A named function can take a function as an input too. In applyTwiceInt,
we first apply f to n, then apply f to that result. We can supply either
a function we've already named or a function written directly with `fun`.
-/
def applyTwiceInt (f : ℤ → ℤ) (n : ℤ) : ℤ := f (f n)

#check applyTwiceInt              -- (ℤ → ℤ) → ℤ → ℤ
#eval applyTwiceInt squareInt (-2) -- 16
#eval applyTwiceInt (fun n ↦ n + 3) 1 -- 7

/-! ### Two ways to write the same function -/

/-
We'll use two names for these equivalent ways of writing a definition.

Parameter form: write the input names and types beside the function's name.

def name (x : A) (y : B) : C := term

Lambda form: write the whole function type, then give a lambda expression
(also called a lambda abstraction) beginning with `fun`.

def name : A → B → C := fun x y ↦ term

Here A, B, and C stand for types, and term is the formula using x and y.
To go from parameter form to lambda form, move the input types into the arrow
type and the input names into `fun`. Keep their order and the formula the same.
These names describe the notation; both forms define the same function.
-/

/-
We wrote squareInt in parameter form and squareIntLambda in lambda form.
The command `#print` shows the definition Lean has stored: both function
bodies are `fun n ↦ n ^ 2`, even though we wrote the inputs in different places.
-/
#print squareInt
#print squareIntLambda

/-
The same idea works for two inputs. Here is averageRat rewritten in lambda form.
These functions agree for every input because we've only rewritten the
definition. The evaluations below let us check an example of that.
-/
def averageRatLambda : ℚ → ℚ → ℚ := fun a b ↦ (a + b) / 2

#check averageRat                 -- ℚ → ℚ → ℚ
#check averageRatLambda           -- ℚ → ℚ → ℚ
#eval averageRat 2 5              -- 7 / 2
#eval averageRatLambda 2 5        -- 7 / 2

/-
The input names are placeholders: `fun x y ↦ (x + y) / 2` works just as well.
Rename them consistently throughout the formula. Changing the types, the order
of the inputs, or the formula can give a different function.
-/

-- Reference: https://lean-lang.org/doc/reference/latest/Terms/Functions/

/-! ## 5. Reading type signatures -/

/-
A type signature tells us what inputs a function accepts and what it returns.
Read arrows from left to right, keeping each parenthesised type together.
Arrows associate to the right: `A → B → C` means `A → (B → C)`.
The signature tells us the types, but we need the definition to know the formula.
-/

/-! ### Number inputs and outputs -/

/-
Read `ℤ → ℤ` as "takes an integer and returns an integer".
For example, `squareInt` accepts `-3` and returns `9`.
Read `ℕ → ℚ` as "takes a natural number and returns a rational number".
Here the natural number is the index of a term in the sequence `1 / (n + 1)`.
-/
def reciprocalSuccessor (n : ℕ) : ℚ := 1 / ((n : ℚ) + 1)

#check squareInt                  -- ℤ → ℤ
#eval squareInt (-3)              -- 9
#check reciprocalSuccessor        -- ℕ → ℚ
#eval reciprocalSuccessor 3       -- 1 / 4

/-
Read `ℚ → ℚ → ℚ` as "takes two rational numbers and returns a rational number".
We can also read it as "takes a rational number and returns a function `ℚ → ℚ`".
Both readings describe `averageRat`: supplying `2` leaves a function that
averages its remaining input with `2`.
-/
#check averageRat                 -- ℚ → ℚ → ℚ
#check averageRat 2               -- ℚ → ℚ
#eval averageRat 2 5              -- 7 / 2

/-! ### A function among the inputs -/

/-
The forward difference of `f` with step `h` at `x` is `f (x + h) - f x`.
Its signature is `ℚ → (ℚ → ℚ) → ℚ → ℚ`: take a rational step, a function
from rationals to rationals, and a rational point; return a rational number.
The parentheses around `ℚ → ℚ` make the second input a whole function.
This measures a change in values; dividing by the step would give a slope.
-/
def forwardDifference (h : ℚ) (f : ℚ → ℚ) (x : ℚ) : ℚ := f (x + h) - f x

#check forwardDifference          -- ℚ → (ℚ → ℚ) → ℚ → ℚ
#eval forwardDifference 1 (fun x ↦ x ^ 2) 3 -- 7: 4² - 3²
#eval forwardDifference (1 / 2) (fun x ↦ x ^ 2) 3 -- 13 / 4

/-
After supplying the step, `forwardDifference 1` has type `(ℚ → ℚ) → (ℚ → ℚ)`.
Read this as "takes a function on the rationals and returns another such function".
Such a transformation of functions is often called an operator.
After supplying the function too, only the point is still needed.
-/
#check forwardDifference 1        -- (ℚ → ℚ) → ℚ → ℚ
#check forwardDifference 1 (fun x ↦ x ^ 2) -- ℚ → ℚ

/-! ### Two function inputs -/

/-
Suppose we want to evaluate `f` along a sequence of rational points `s`.
Read `(ℚ → ℚ) → (ℕ → ℚ) → ℕ → ℚ` as "takes a function on the rationals,
a rational-valued sequence, and a natural-number index; returns a rational".
Here `s n` gives the point, and `f (s n)` gives the value at that point.
With just `f` and `s` supplied, the output is the sampled sequence `ℕ → ℚ`.
-/
def sampleAlong (f : ℚ → ℚ) (s : ℕ → ℚ) (n : ℕ) : ℚ := f (s n)

#check sampleAlong                -- (ℚ → ℚ) → (ℕ → ℚ) → ℕ → ℚ
#check sampleAlong (fun x ↦ x ^ 2) reciprocalSuccessor -- ℕ → ℚ
#eval sampleAlong (fun x ↦ x ^ 2) reciprocalSuccessor 3 -- 1 / 16
#eval sampleAlong (fun x ↦ 2 * x + 1) (fun n ↦ (n : ℚ) / 2) 3 -- 4

/-! ### An operator as an input -/

/-
To take a second forward difference, we apply the same operator twice.
Read `((ℚ → ℚ) → (ℚ → ℚ)) → (ℚ → ℚ) → ℚ → ℚ` in three parts:
take an operator that transforms functions on the rationals,
then a function on the rationals, then a rational point; return a rational.
The outer parentheses keep the operator's type together.
-/
def applyOperatorTwice (T : (ℚ → ℚ) → (ℚ → ℚ)) (f : ℚ → ℚ) (x : ℚ) : ℚ :=
  T (T f) x

#check applyOperatorTwice         -- ((ℚ → ℚ) → (ℚ → ℚ)) → (ℚ → ℚ) → ℚ → ℚ
#check applyOperatorTwice (forwardDifference 1) -- (ℚ → ℚ) → ℚ → ℚ

/-
Use `forwardDifference 1` as the operator and `fun x ↦ x ^ 2` as the function.
At `3`, the first differences at `3` and `4` are `7` and `9`, so the second
difference is `9 - 7 = 2`. The same construction works for other functions too.
-/
#eval applyOperatorTwice (forwardDifference 1) (fun x ↦ x ^ 2) 3 -- 2
#eval applyOperatorTwice (forwardDifference 1) (fun x ↦ x ^ 3) 3 -- 24

/-!
## 6. Exercises

For exercises 1–5, use lambda expressions (`fun`); for exercises 11–13, write
definitions in parameter form. Check each function's type and evaluate it at
the suggested inputs.
For the prediction exercises, write down the type or value you expect, then copy
the commands below the comment and run them.
For exercises 14–20, practise rewriting and matching definitions in parameter
form and lambda form.
-/

/-
1. Write a function `ℕ → ℕ` that sends `n` to `n² + 3n + 1`.
   Evaluate it at `0`, `2`, and `5`.
-/

/-
2. Write a function `ℤ → ℤ` that sends `n` to `(n - 2)² - (n + 2)²`.
   Evaluate it at `-3`, `0`, and `3`.
-/

/-
3. Write a function `ℚ → ℚ` that sends `x` to `1 / (x² + 1)`.
   Evaluate it at `0`, `1`, and `2`.
-/

/-
4. Write a function `ℕ → ℚ` that sends `n` to `1 / (n + 1)`.
   Make sure the division happens in `ℚ`. Evaluate it at `0`, `1`, and `3`.
-/

/-
5. Write a function `ℚ → ℚ → ℚ` that takes two numbers and returns their average.
   Check its type after supplying just the first input, `1 / 3`.
   Evaluate it on `1 / 3` and `2 / 3`, then on `-2` and `5`.
-/

/-
6. Predict the types reported by `#check` and the value returned by #eval.

- `#check (fun n : ℕ ↦ (n : ℚ) / 2)`
- `#check (fun n : ℕ ↦ (n : ℚ) / 2) 5`
- `#eval (fun n : ℕ ↦ (n : ℚ) / 2) 5`
-/

/-
7. Predict the types and values below. Watch which number system each function uses.

- `#check (fun n : ℕ ↦ n - 5 + 5)`
- `#check (fun n : ℤ ↦ n - 5 + 5)`
- `#eval (fun n : ℕ ↦ n - 5 + 5) 3`
- `#eval (fun n : ℤ ↦ n - 5 + 5) 3`
-/

/-
8. A function can take another function as its input. Predict the type and value
    below. The expression `f (f (-2))` applies `f` twice, starting at `-2`.

- `#check (fun f : ℤ → ℤ ↦ f (f (-2)))`
- `#eval (fun f : ℤ → ℤ ↦ f (f (-2))) (fun n : ℤ ↦ n ^ 2 - 1)`
-/

/-
9. Predict `9 / 4` in `ℕ`, `ℤ`, and `ℚ`. Write a `#check` and a `#eval` command for each
   number system, then run them to check your predictions.
-/

/-
10. Predict the types and values below, paying attention to when each cast happens.

- `#check ((11 / 4 : ℕ) : ℚ)`
- `#check ((11 : ℕ) : ℚ) / 4`
- `#eval ((11 / 4 : ℕ) : ℚ)`
- `#eval ((11 : ℕ) : ℚ) / 4`
-/

/-
11. Define `cubicPolynomial : ℤ → ℤ` to send `n` to `n³ - 2n + 1`.
    Check its type and evaluate it at `-2`, `0`, and `3`.
-/

/-
12. Define `rationalQuotient` with two integer inputs `a` and `b` and an output in `ℚ`.
    It should return `a / b`, with the division performed in `ℚ`.
    Check `rationalQuotient 7`, then evaluate the function on `7` and `2`,
    on `-3` and `4`, and on `5` and `0`.
-/

/-
13. Define `addImages` to take a function `f : ℤ → ℤ` and two integers `a` and `b`,
    returning `f a + f b`. Check the type of `addImages squareInt`.
    Evaluate `addImages squareInt 2 (-3)` and `addImages squarePlusOne 1 2`.
-/

/-
14. Rewrite this definition from parameter form into lambda form, naming it `tripleMinusFourLambda`.
    Check both types and use `#print` to compare the stored definitions.
    Evaluate both functions at `-2`, `0`, and `3`.

`def tripleMinusFour (x : ℤ) : ℤ := 3 * x - 4`
-/

/-
15. Match each definition in parameter form with its equivalent in lambda form.
    Copy the definitions below into your Lean code, check their types, and evaluate
    all four on `3` and `5` to check whether your matches are correct.

- `def p1 (a b : ℤ) : ℤ := a - 2 * b`
- `def p2 : ℤ → ℤ → ℤ := fun x y ↦ x - 2 * y`
- `def p3 : ℤ → ℤ → ℤ := fun x y ↦ y - 2 * x`
- `def p4 (x y : ℤ) : ℤ := y - 2 * x`
-/

/-
16. Which definition in lambda form, `h2` or `h3`, is equivalent to `h1` in parameter form?
    Copy the definitions into your Lean code and check their types.
    Predict and evaluate all three at `2`, `5`, and `8`. Find an input where the
    function not equivalent to `h1` gives a different result from `h1`.

- `def h1 (n : ℕ) : ℤ := (n : ℤ) - 5`
- `def h2 : ℕ → ℤ := fun n ↦ ((n - 5 : ℕ) : ℤ)`
- `def h3 : ℕ → ℤ := fun n ↦ (n : ℤ) - 5`
-/

/-
17. Rewrite this definition from parameter form into lambda form, naming it `weightedAverageLambda`.
    Check both types and use `#print` to compare the stored definitions.
    Check the type of each function after supplying `1 / 2` as the first input.
    Evaluate both on `1 / 2` and `2`, then on `-1` and `4`.

`def weightedAverage (a b : ℚ) : ℚ := (2 * a + b) / 3`
-/

/-
18. Rewrite this definition from parameter form into lambda form, naming it `composeAtLambda`.
    Check both types and use `#print` to compare the stored definitions.
    Evaluate both with `squareInt`, `squarePlusOne`, and `2` as inputs.
    Then swap the two function inputs and evaluate again.

`def composeAt (f g : ℤ → ℤ) (n : ℤ) : ℤ := f (g n)`
-/

/-
19. Match each definition in parameter form with its equivalent in lambda form.
    Copy the definitions into your Lean code and check their types.
    Predict and evaluate all four on `1` and `3`, then on `2` and `0`,
    to check whether your matches are correct.

- `def q1 (a b : ℚ) : ℚ := a / (b + 1)`
- `def q2 : ℚ → ℚ → ℚ := fun x y ↦ y / (x + 1)`
- `def q3 : ℚ → ℚ → ℚ := fun x y ↦ x / (y + 1)`
- `def q4 (a b : ℚ) : ℚ := b / (a + 1)`
-/

/-
20. Match each definition in parameter form with its equivalent in lambda form.
    Copy the definitions into your Lean code and check their types.
    Predict and evaluate all four with `squareInt` as the function input,
    first at `2`, then at `-1`, to check whether your matches are correct.

- `def r1 (f : ℤ → ℤ) (n : ℤ) : ℤ := f (f n)`
- `def r2 : (ℤ → ℤ) → ℤ → ℤ := fun g x ↦ g x + x`
- `def r3 : (ℤ → ℤ) → ℤ → ℤ := fun g x ↦ g (g x)`
- `def r4 (f : ℤ → ℤ) (n : ℤ) : ℤ := f n + n`
-/
