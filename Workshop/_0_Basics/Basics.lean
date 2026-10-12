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
its output in the **Lean Infoview**. Try changing a few inputs as you go.
For your own notes, use `--` for a line comment or `/- ... -/` for a block comment.
-/

import Mathlib.Data.Rat.Defs

/-! ## 1. Checking types and evaluating values -/

/-
Start with these two commands: `#check` tells us **what kind of object we have**,
and `#eval` works out its **value**. Here, 42 is a natural number.
-/
#check 42                         -- ℕ
#eval 42                          -- 42

/-
Our familiar number systems are **types** in Lean. The natural numbers start at 0.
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
For text, use double quotes around a **string** and single quotes around a **character**.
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
Pay attention to the **number system**: the *same expression* can give different results.
In ℕ, 2 - 5 must still be a natural number, so it becomes 0. In ℤ, we get -3.
-/
#eval (2 : ℕ) - 5                 -- 0: subtraction in ℕ stops at zero
#eval (2 : ℤ) - 5                 -- -3: ℤ allows negative results
#eval (7 : ℤ) / 2                 -- 3: division in ℤ returns an integer
#eval (7 : ℚ) / 2                 -- 7 / 2: exact rational division

/-
For division in ℤ, Lean chooses a **nonnegative remainder** (*Euclidean division*).
For -7 divided by 3, this means a quotient of -3 and a remainder of 2.
-/
#eval (-7 : ℤ) / 3                -- -3
#eval (-7 : ℤ) % 3                -- 2, since -7 = (-3) * 3 + 2

/-
The zeros and integer quotients above come from the **arithmetic of the chosen type**.
`#eval` simply reports the result. There is **no fixed size limit** for ℕ or ℤ,
so large numbers work too, as long as the computer has enough memory.
-/
#eval (100000000000000000000 : ℕ) + 1 -- 100000000000000000001
#eval (-100000000000000000000 : ℤ) - 1 -- -100000000000000000001

/-
Division by zero may surprise you: Lean returns 0 in ℕ, ℤ, and ℚ.
This convention gives division a value for every input, making it a **total function**.
-/
#eval (7 : ℕ) / 0                 -- 0
#eval (7 : ℤ) / 0                 -- 0
#eval (7 : ℚ) / 0                 -- 0

/-
We still need the usual **nonzero assumption** when cancelling in ℚ.
Dividing by 2 and multiplying by 2 gets us back to 7; doing the same with 0 doesn't.
-/
#eval ((7 : ℚ) / 2) * 2           -- 7
#eval ((7 : ℚ) / 0) * 0           -- 0

/-
Sometimes we already have a value in ℕ and want to use it in ℤ or ℚ.
Writing the new type outside the old one asks Lean to convert it: this is a **cast**.
The value stays 7, but we can now use the arithmetic of the new number system.
-/
#check ((7 : ℕ) : ℤ)              -- ℤ: Lean inserts a coercion from ℕ to ℤ
#eval ((7 : ℕ) : ℤ)               -- 7
#eval ((7 : ℕ) : ℚ) / 2           -- 7 / 2: cast before dividing
#eval ((-3 : ℤ) : ℚ) / 2          -- -3 / 2: cast from ℤ to ℚ

/-
The **order matters** here. If we divide in ℕ first, we have already lost the remainder
by the time we cast to ℚ. Put `: ℕ` on the whole inner expression to make sure
the calculation happens there. The subtraction examples show the same issue.
-/
#eval ((7 / 2 : ℕ) : ℚ)           -- 3: division happened in ℕ first
#eval ((2 : ℕ) : ℤ) - 5           -- -3: cast before subtracting
#eval ((2 - 5 : ℕ) : ℤ)           -- 0: subtraction happened in ℕ first

/-! ## 3. Functions and Definitions -/

/-! ### Function types and application -/

/-
A function of type `A → B` takes an **input** in `A` and returns an **output** in `B`.
For example, `String.length` counts the characters in a string, so its type is
`String → ℕ`. To apply a function, put its input after a space: `f x`.
Use `#check` to inspect its type and `#eval` to compute its value on an input.
-/
#check String.length              -- String → ℕ
#eval String.length "Lean"        -- 4

/-! ### Writing functions with `fun` -/

/-
Write `fun n : ℕ ↦ n + 1` to describe a function without giving it a name.
This is a **lambda expression**, also called a *lambda abstraction*. Here `n` is the
input, `ℕ` is its type, and the expression after `↦` gives the output: its successor.
-/
#check (fun n : ℕ ↦ n + 1)       -- ℕ → ℕ
#eval (fun n : ℕ ↦ n + 1) 4      -- 5

/-
We can work in other number systems too. This function squares an integer.
Use parentheses around a negative input so Lean doesn't read it as subtraction.
-/
#check (fun n : ℤ ↦ n ^ 2)       -- ℤ → ℤ
#eval (fun n : ℤ ↦ n ^ 2) (-3)   -- 9

-- Here is the function x ↦ x / 2 on ℚ. Try it on an integer and on a fraction.
#check (fun x : ℚ ↦ x / 2)          -- ℚ → ℚ
#eval (fun x : ℚ ↦ x / 2) 7         -- 7 / 2
#eval (fun x : ℚ ↦ x / 2) (3 / 4)   -- 3 / 8

/-! ### Two ways to write the same function -/

/-
With `def`, we can give a function a name and use it without rewriting its formula.
In **parameter form**, the input names and types go beside the function's name.
Here `squareInt` takes an integer `n` and returns an integer. The symbol `:=`
introduces the expression Lean uses to compute the output.
-/
def squareInt (n : ℤ) : ℤ := n ^ 2

#check squareInt                  -- ℤ → ℤ
#eval squareInt (-3)              -- 9
#eval squareInt 5                 -- 25

/-
In **lambda form**, write the whole function type after the name, then give a lambda
expression beginning with `fun`. This defines the same squaring function.
-/
def squareIntLambda : ℤ → ℤ := fun n ↦ n ^ 2

#check squareIntLambda            -- ℤ → ℤ
#eval squareIntLambda (-3)        -- 9
#eval squareIntLambda 5           -- 25

/-
The two forms follow these patterns, where `A` and `B` stand for types and
`term` is an expression using `x`:

**Parameter form:** `def name (x : A) : B := term`
**Lambda form:** `def name : A → B := fun x ↦ term`

To go from **parameter form** to **lambda form**, move the input type into the arrow
type and the input variable name into `fun`. *Keep the formula the same*.
The input variable name is a *placeholder*: `fun x : ℤ ↦ x ^ 2` works just as well as
`fun n : ℤ ↦ n ^ 2`. Rename it consistently throughout the formula.
-/

/-
The command `#print` shows the definition Lean has stored. Both function
bodies below are `fun n ↦ n ^ 2`, even though we wrote both functions differently.
-/
#print squareInt
#print squareIntLambda

/-! ### Building functions from existing functions -/

/-
Once a function has a name, we can use it in another definition.
Here we square `n` and add `1`. We can also feed the result into `squareInt` again:
in `squareInt (squarePlusOne 2)`, the inner application gives `5`, then we square it.
-/
def squarePlusOne (n : ℤ) : ℤ := squareInt n + 1

#check squarePlusOne              -- ℤ → ℤ
#eval squarePlusOne (-3)          -- 10
#eval squareInt (squarePlusOne 2) -- 25

/-! ### Several inputs and partial application -/

/-
We can give a function two inputs: `fun a b : ℕ ↦ a + b` adds two natural numbers.
Lean reads `ℕ → ℕ → ℕ` as `ℕ → (ℕ → ℕ)`. Supplying just the first input
leaves a function waiting for the second; this is called **partial application**.
Likewise, `f a b` means `(f a) b`: first apply `f` to `a`, then the result to `b`.
-/
#check (fun a b : ℕ ↦ a + b)     -- ℕ → ℕ → ℕ
#check (fun a b : ℕ ↦ a + b) 3   -- ℕ → ℕ (one argument still needed)
#eval (fun a b : ℕ ↦ a + b) 3 4  -- 7

/-
The same idea works with named functions. For two inputs of the same type,
we can group their names as `(a b : ℚ)`. Here we take their average.
-/
def averageRat (a b : ℚ) : ℚ := (a + b) / 2

#check averageRat                 -- ℚ → ℚ → ℚ
#check averageRat (1 / 3)         -- ℚ → ℚ
#eval averageRat (1 / 3) (2 / 3)  -- 1 / 2

/-
To rewrite this definition in **lambda form**, keep the inputs in the **same order**.
These are the general patterns for two inputs, whose types may differ:

**Parameter form:** `def name (x : A) (y : B) : C := term`
**Lambda form:** `def name : A → B → C := fun x y ↦ term`

Here `A`, `B`, and `C` stand for types.
Changing the input types, their order, or the formula can give a different function.
-/
def averageRatLambda : ℚ → ℚ → ℚ := fun a b ↦ (a + b) / 2

#check averageRat                 -- ℚ → ℚ → ℚ
#check averageRatLambda           -- ℚ → ℚ → ℚ
#eval averageRat 2 5              -- 7 / 2
#eval averageRatLambda 2 5        -- 7 / 2

/-! ### Functions as inputs -/

/-
**Functions are values** in Lean too, so we can pass one to another function.
Here the input `f` has type `ℕ → ℕ`, and the outer function applies `f` to `3`.
The parentheses in `(ℕ → ℕ) → ℕ` tell us that the input is itself a function.
-/
#check (fun f : ℕ → ℕ ↦ f 3)     -- (ℕ → ℕ) → ℕ

/-
To evaluate this, supply a function for `f`. Passing `n ↦ n²` gives `3² = 9`;
passing `n ↦ n + 1` gives `3 + 1 = 4`.
-/
#eval (fun f : ℕ → ℕ ↦ f 3) (fun n : ℕ ↦ n ^ 2) -- 9
#eval (fun f : ℕ → ℕ ↦ f 3) (fun n : ℕ ↦ n + 1) -- 4

/-
A named function can take a function as an input too. In `applyTwiceInt`,
we first apply `f` to `n`, then apply `f` to that result. We can supply either
a function we've already named or a lambda expression written directly with `fun`.
-/
def applyTwiceInt (f : ℤ → ℤ) (n : ℤ) : ℤ := f (f n)

#check applyTwiceInt                    -- (ℤ → ℤ) → ℤ → ℤ
#eval applyTwiceInt squareInt (-2)      -- 16
#eval applyTwiceInt (fun n ↦ n + 3) 1   -- 7

/-! ## 4. Reading type signatures -/

/-
A function's **type signature** describes the types of its inputs and its output.
To view one, write a command such as `#check applyTwiceInt` and put your cursor
on that line to see Lean's response in the Infoview. You can also hover over
a function's name in the editor to see its type.

Being able to infer a function's inputs and outputs from its type signature is
important in Lean. It tells us what arguments to supply and what kind of result
to expect, even before we inspect the definition. The **types are fixed**, but names
for the inputs' roles, such as "step" or "sampling point", are *interpretations*.
Without the function body, the signature alone doesn't tell us those roles
or what the function computes. We'll first read just the types, then use the
definition to interpret them, choose inputs, check the remaining type, and evaluate.
-/

/-! ### Reading a signature with two function inputs -/

/-
Consider the signature `(ℚ → ℚ) → (ℕ → ℚ) → ℕ → ℚ`.
Read it as "takes a function from `ℚ` to `ℚ`, a function from `ℕ` to `ℚ`,
and a natural number; returns a rational number".
Keep each parenthesised type together: the first two inputs are **whole functions**.
The final `ℚ` is the result type once *all three inputs* have been supplied.
-/
def sampleAlong (f : ℚ → ℚ) (s : ℕ → ℚ) (n : ℕ) : ℚ := f (s n)

/-
For `sampleAlong`, we can give the inputs more specific roles: a function to
sample, a sequence of sampling points, and an index. The body `f (s n)` tells us
how they are used: `n` selects the point `s n`, and we evaluate `f` at that point.
This interpretation comes from the **definition**, not just the signature.
-/
#check sampleAlong                -- (ℚ → ℚ) → (ℕ → ℚ) → ℕ → ℚ

/-
Choose `fun x ↦ x ^ 2` for `f` and `fun n ↦ (n : ℚ) / 2` for `s`.
After supplying `f`, we still need a sequence and an index. After supplying `s`
too, we have a new sequence `ℕ → ℚ`. At index `3`, the point is `3 / 2`,
so its square is `9 / 4`. Watch the **remaining type** as we supply each input.
-/
#check sampleAlong (fun x ↦ x ^ 2) -- (ℕ → ℚ) → ℕ → ℚ
#check sampleAlong (fun x ↦ x ^ 2) (fun n ↦ (n : ℚ) / 2) -- ℕ → ℚ
#check sampleAlong (fun x ↦ x ^ 2) (fun n ↦ (n : ℚ) / 2) 3 -- ℚ
#eval sampleAlong (fun x ↦ x ^ 2) (fun n ↦ (n : ℚ) / 2) 3 -- 9 / 4
#eval sampleAlong (fun x ↦ 2 * x + 1) (fun n ↦ (n : ℚ) / 2) 3 -- 4

/-! ### Partial application produces an operator -/

/-
Now read `ℚ → (ℚ → ℚ) → ℚ → ℚ`: take a rational number, a function
from `ℚ` to `ℚ`, and another rational number; return a rational number.
-/
def forwardDifference (h : ℚ) (f : ℚ → ℚ) (x : ℚ) : ℚ := f (x + h) - f x

/-
For `forwardDifference`, read the inputs as a step `h`, a function `f`, and
a point `x`. The body `f (x + h) - f x` gives these roles their meaning:
we compare the function's values at `x + h` and `x`. This measures a change
in values; dividing by a nonzero step would give a slope.
-/
#check forwardDifference          -- ℚ → (ℚ → ℚ) → ℚ → ℚ

/-
Fix the step at `1`. The remaining type is `(ℚ → ℚ) → ℚ → ℚ`, which we can
regroup as `(ℚ → ℚ) → (ℚ → ℚ)` because arrows **associate to the right**.
Read this as "takes a function on the rationals and returns another such function";
we call such a transformation an **operator**. Supplying the squaring function
leaves a function waiting for a point. Supplying `3` then gives `4² - 3² = 7`.
-/
#check forwardDifference 1        -- (ℚ → ℚ) → ℚ → ℚ
#check forwardDifference 1 (fun x ↦ x ^ 2) -- ℚ → ℚ
#check forwardDifference 1 (fun x ↦ x ^ 2) 3 -- ℚ
#eval forwardDifference 1 (fun x ↦ x ^ 2) 3 -- 7
#eval forwardDifference (1 / 2) (fun x ↦ x ^ 2) 3 -- 13 / 4

/-! ### An operator as an input -/

/-
Read `((ℚ → ℚ) → (ℚ → ℚ)) → (ℚ → ℚ) → ℚ → ℚ` in three parts.
The first input is an operator that transforms functions on the rationals.
The second is a function on the rationals, and the third is a rational number;
the result is a rational number. The **outer parentheses** keep the operator's
whole type together.
-/
def applyOperatorTwice (T : (ℚ → ℚ) → (ℚ → ℚ)) (f : ℚ → ℚ) (x : ℚ) : ℚ :=
  T (T f) x

#check applyOperatorTwice         -- ((ℚ → ℚ) → (ℚ → ℚ)) → (ℚ → ℚ) → ℚ → ℚ

/-
Here `T (T f) x` applies the operator *twice* to `f`, then evaluates at `x`.
The type of `forwardDifference 1` matches the first input, so we can supply it
as the operator. We still need a function and a point. Choose `fun x ↦ x ^ 2`
and then `3`. This computes a second forward difference: the first differences
at `3` and `4` are `7` and `9`, so the result is `9 - 7 = 2`.
-/
#check applyOperatorTwice (forwardDifference 1) -- (ℚ → ℚ) → ℚ → ℚ
#check applyOperatorTwice (forwardDifference 1) (fun x ↦ x ^ 2) -- ℚ → ℚ
#check applyOperatorTwice (forwardDifference 1) (fun x ↦ x ^ 2) 3 -- ℚ
#eval applyOperatorTwice (forwardDifference 1) (fun x ↦ x ^ 2) 3 -- 2
#eval applyOperatorTwice (forwardDifference 1) (fun x ↦ x ^ 3) 3 -- 24

/-!
## 5. Exercises

For exercises 1–5, use lambda expressions (`fun`); for exercises 11–13, write
definitions in **parameter form**. Check each function's type and evaluate it at
the suggested inputs.
For the prediction exercises, write down the type or value you expect, then copy
the commands below the comment and run them.
For exercises 14–20, practise rewriting and matching definitions in **parameter
form** and **lambda form**.
For exercises 21–25, read type signatures and test your predictions with `#check`.
Some proposed calls are **deliberately invalid**; try them *one at a time*, then
comment out the rejected calls so your file still compiles.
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
10. Predict the types and values below, paying attention to **when each cast happens**.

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
14. Rewrite this definition from **parameter form** into **lambda form**, naming it `tripleMinusFourLambda`.
    Check both types and use `#print` to compare the stored definitions.
    Evaluate both functions at `-2`, `0`, and `3`.

`def tripleMinusFour (x : ℤ) : ℤ := 3 * x - 4`
-/

/-
15. Match each definition in **parameter form** with its equivalent in **lambda form**.
    Copy the definitions below into your Lean code, check their types, and evaluate
    all four on `3` and `5` to check whether your matches are correct.

- `def p1 (a b : ℤ) : ℤ := a - 2 * b`
- `def p2 : ℤ → ℤ → ℤ := fun x y ↦ x - 2 * y`
- `def p3 : ℤ → ℤ → ℤ := fun x y ↦ y - 2 * x`
- `def p4 (x y : ℤ) : ℤ := y - 2 * x`
-/

/-
16. Which definition in **lambda form**, `h2` or `h3`, is equivalent to `h1` in **parameter form**?
    Copy the definitions into your Lean code and check their types.
    Predict and evaluate all three at `2`, `5`, and `8`. Find an input where the
    function not equivalent to `h1` gives a *different result* from `h1`.

- `def h1 (n : ℕ) : ℤ := (n : ℤ) - 5`
- `def h2 : ℕ → ℤ := fun n ↦ ((n - 5 : ℕ) : ℤ)`
- `def h3 : ℕ → ℤ := fun n ↦ (n : ℤ) - 5`
-/

/-
17. Rewrite this definition from **parameter form** into **lambda form**, naming it `weightedAverageLambda`.
    Check both types and use `#print` to compare the stored definitions.
    Check the type of each function after supplying `1 / 2` as the first input.
    Evaluate both on `1 / 2` and `2`, then on `-1` and `4`.

`def weightedAverage (a b : ℚ) : ℚ := (2 * a + b) / 3`
-/

/-
18. Rewrite this definition from **parameter form** into **lambda form**, naming it `composeAtLambda`.
    Check both types and use `#print` to compare the stored definitions.
    Evaluate both with `squareInt`, `squarePlusOne`, and `2` as inputs.
    Then **swap the two function inputs** and evaluate again.

`def composeAt (f g : ℤ → ℤ) (n : ℤ) : ℤ := f (g n)`
-/

/-
19. Match each definition in **parameter form** with its equivalent in **lambda form**.
    Copy the definitions into your Lean code and check their types.
    Predict and evaluate all four on `1` and `3`, then on `2` and `0`,
    to check whether your matches are correct.

- `def q1 (a b : ℚ) : ℚ := a / (b + 1)`
- `def q2 : ℚ → ℚ → ℚ := fun x y ↦ y / (x + 1)`
- `def q3 : ℚ → ℚ → ℚ := fun x y ↦ x / (y + 1)`
- `def q4 (a b : ℚ) : ℚ := b / (a + 1)`
-/

/-
20. Match each definition in **parameter form** with its equivalent in **lambda form**.
    Copy the definitions into your Lean code and check their types.
    Predict and evaluate all four with `squareInt` as the function input,
    first at `2`, then at `-1`, to check whether your matches are correct.

- `def r1 (f : ℤ → ℤ) (n : ℤ) : ℤ := f (f n)`
- `def r2 : (ℤ → ℤ) → ℤ → ℤ := fun g x ↦ g x + x`
- `def r3 : (ℤ → ℤ) → ℤ → ℤ := fun g x ↦ g (g x)`
- `def r4 (f : ℤ → ℤ) (n : ℤ) : ℤ := f n + n`
-/

/-
21. A function has signature `(ℚ → ℚ) → (ℕ → ℚ) → ℕ → ℚ`.
    Which calls below supply valid inputs, *in the correct order*?
    Predict the result type of each valid call, then use `#check` with
    `sampleAlong` to test your answers.

- `sampleAlong (fun x : ℚ ↦ x ^ 2) (fun n : ℕ ↦ (n : ℚ) / 2) 3`
- `sampleAlong (fun n : ℕ ↦ (n : ℚ) / 2) (fun x : ℚ ↦ x ^ 2) 3`
- `sampleAlong squareInt (fun n : ℕ ↦ (n : ℚ) / 2) 3`
- `sampleAlong (fun x : ℚ ↦ x ^ 2) (fun n : ℕ ↦ (n : ℚ) / 2) (-1 : ℤ)`
-/

/-
22. Read the signature `ℚ → (ℚ → ℚ) → ℚ → ℚ` of `forwardDifference`.
    Which calls below are valid? For each valid call, decide whether the result
    is a **rational number or a function**, and write its type. Check with `#check`.

- `forwardDifference (1 / 2)`
- `forwardDifference (1 / 2) (fun x : ℚ ↦ x ^ 2)`
- `forwardDifference (1 / 2) (fun x : ℚ ↦ x ^ 2) 3`
- `forwardDifference (fun x : ℚ ↦ x ^ 2) (1 / 2) 3`
- `forwardDifference (1 / 2) (fun x : ℚ ↦ x ^ 2) 3 4`
-/

/-
23. The signature of `applyOperatorTwice` is
    `((ℚ → ℚ) → (ℚ → ℚ)) → (ℚ → ℚ) → ℚ → ℚ`.
    Which calls below supply a suitable **operator as the first input**?
    Check your answers with `#check`. For each valid call, predict its value
    and then verify it with `#eval`.

- `applyOperatorTwice (forwardDifference 1) (fun x : ℚ ↦ x ^ 2) 3`
- `applyOperatorTwice averageRat (fun x : ℚ ↦ x ^ 2) 3`
- `applyOperatorTwice (forwardDifference 1 (fun x : ℚ ↦ x ^ 2)) (fun x : ℚ ↦ x ^ 2) 3`
- `applyOperatorTwice (fun f : ℚ → ℚ ↦ fun x : ℚ ↦ f (x + 1)) (fun x : ℚ ↦ x ^ 2) 3`
-/

/-
24. Suppose you know only the signature `(ℚ → ℚ) → (ℕ → ℚ) → ℕ → ℚ`.
    Which readings below are correct? Use `sampleAlong` and `#check` to test
    the claimed input types and the types left after partial application.

- "It takes a function from `ℚ` to `ℚ`, a function from `ℕ` to `ℚ`, and a natural
   number, and returns a rational number."
- "Its first two inputs are both functions from `ℚ` to `ℚ`."
- "After supplying *only the first input*, the result has type `ℕ → ℚ`."
- "After supplying *both function inputs*, the result has type `ℕ → ℚ`."
-/
