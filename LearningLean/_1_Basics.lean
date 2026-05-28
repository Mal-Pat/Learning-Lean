/-!
# Arithmetic Expressions

`#eval <arith_expr>` evaluates an arithmetic expression.
`#check <arith_expr>` shows the type of an arithmetic expression.
-/

#eval 1
#check 1

#eval 1 + 1 -- addition
#check 1 + 1

#eval 5 - 2 -- subtraction
#check 5 - 2

#eval 2 ^ 2 -- power
#check 2 ^ 2

#eval 15 / 3 -- division
#check 15 / 3

#eval 2 * 3 -- multiplication
#check 2 * 3

#eval 31 % 8 -- remainder
#check 31 % 8

/-!
# Coercion into different types

Lean defaults to type `Nat` for positive natural numbers.
However, operations like `2 - 5` and `8 / 6` do not have answers in `Nat`.
Evaluating these will result in `0` and `1` respectively.

We wish to evaluate `2 - 5` as an integer and `8 / 6` as a rational.

Specify the type using `:`.
-/

#check 1
#check (1 : Nat)
#check (1 : Int)
#check (1 : Rat)

#eval 2 - 5
#check 2 - 5

#eval (2 : Int) - (5 : Int)
#check (2 : Int) - (5 : Int)

#eval 8 / 6
#check 8 / 6

#eval (8 : Rat) / 6   -- it even simplified the fraction
#check (8 : Rat) / 6

/-!
# Boolean Expressions

We can again use `#eval` and `#check` here.

Ignore the `Prop` type - you can treat it as `Bool` itself for now.

You can compose `Bool` expressions using
- and: `<expr1> && <expr2>`
- or:  `<expr1> || <expr2>`
- not: `! <expr>`
-/

#check true
#check false

#eval 1 == 1
#check 1 == 1

#eval 1 != 1
#check 1 != 1

#eval 5 < 3
#check 5 < 3

#eval 4 ≤ 7
#check 4 ≤ 7

-- **Note**: You can type `≤` as `\le`

#eval (1 == 1) && (5 < 3)
#check (1 == 1) && (5 < 3)

#eval (1 != 2) || (5 ≤ 3)
#check (1 != 2) || (5 ≤ 3)

#eval !(1 == 2)
#check !(1 == 2)

/-
# String and Char Types

Enclose strings in double quotes.
Enclose chars in single quotes.
-/

#check "hi"
#eval "hi"

-- `String.append s1 s2` appends the strings `s1` and `s2`
#check String.append "hello" "world"
#eval String.append "hello" "world"

#check 'h'
#eval 'h'

/-!
# Defining a function

Syntax : `def <name> <args> : <output_type> := <value>`

Note that there is no concept of `return`,
since pure functions don't have any side effects.
The `<value>` expression is exactly what is evaluated and "returned".

The `<args>` must be separated from the `<name>` by a whitespace.

Use `#check <name>` to check the type of a function.
The type will be `<args> → <output_type>`

Use `#eval <name> <args>` to evaluate the function at some args.
-/

/-- A constant without any args -/
def two : Nat := 2

#check two
#eval two

/-- A function that adds 1 to `n` -/
def add_one (n : Nat) : Nat := n + 1

#check add_one
#eval add_one 3

/-- A function that calculates `n` mod 5 -/
def mod5 (n : Nat) : Nat := n % 5

#check mod5
#eval mod5 8

/-- A function that calculates `n` squared -/
def sq (n : Nat) : Nat := n ^ 2

#check sq
#eval sq 6

/-- A function that checks if a number is even -/
def is_even (n : Nat) : Bool :=
  n % 2 == 0

#check is_even
#eval is_even 1
#eval is_even 2

/-- Defining the XOR function that operates on two `Bool` terms -/
def XOR (a : Bool) (b : Bool) : Bool :=
  (!a && b) || (a && !b)

#check XOR
#eval XOR true true
#eval XOR true false
#eval XOR (1 != 3) (3 < 5)

/-
**Note**: If we have arguments of the same type next to each other,
we can write them together in one bracket
-/

def XOR' (a b : Bool) : Bool :=
  (!a && b) || (a && !b)

#check XOR'
#eval XOR' true true
#eval XOR' true false
#eval XOR' (1 != 3) (3 < 5)

/-
Characters like `?`, `!`, `'` can be part of function
names, except at the start
-/

/-
You can also partially apply the arguments to a function.
For example, just providing the first argument to `XOR'`
results in a function from `Bool → Bool`.
-/

#check XOR'            -- `Bool → Bool → Bool`
#check XOR' true       -- `Bool → Bool`
#check XOR' true false -- `Bool`

/-
You can compose two functions as shown below, as long as
the output type of the inner function matches the input
type of the outer function.
-/

/-- A function that checks if `n` mod 5 is even or not -/
def is_mod5_even? (n : Nat) : Bool :=
  is_even (mod5 n)

#check is_mod5_even?
#eval is_mod5_even? 11
#eval is_mod5_even? 12

/-!
# If-Else Statement

Syntax : `if <bool_expr> then <expr1> else <expr2>`
-/

def can_vote? (age : Nat) : String :=
  if age < 18 then
    "No"
  else
    "Yes"

#check can_vote?
#eval can_vote? 15
#eval can_vote? 18

/-
**Note**: Do not worry too much about indentation and spaces
These things do matter in certain cases; but generally, you're fine
For example, this is perfectly valid Lean code:
-/

def
          can_vote?? (
    age
  :                          Nat
                       ) :
              String
    :=

                  if
      age

  <          18
                        then "Nope"
    else

"Yepp"

#check can_vote??
#eval can_vote?? 15
#eval can_vote?? 18

/-
# Functions as arguments

You can also pass functions as arguments to other functions.
Ensure you correctly specify the full type of the function.
-/

/-- A function that checks if `f n` is even or not -/
def is_f_n_even? (f : Nat → Nat) (n : Nat) : Bool :=
  is_even (f n)

#check is_f_n_even?      -- (Nat → Nat) → Nat → Bool
#check is_f_n_even? mod5 -- Nat → Bool

-- **Note**: `is_f_n_even? mod5` is the same as `is_mod5_even?`

#eval is_f_n_even? mod5 11
#eval is_f_n_even? mod5 12

#check_failure is_f_n_even? is_even

/-
**Note**: You cannot pass a function of the incorrect type.
In the above example, `is_even` has type `Nat → Bool`,
whereas `is_f_n_even?` expects it to have type `Nat → Nat`.
The error message clearly tells us so.
-/

/-
The `#check_failure` command helps us avoid an error warning
while still displaying the error message.
-/

/-!
# Recursion

Being a functional programming langauge,
Lean does not have loops.

We can emulate loops using recursion.
-/

/-- Sum all numbers from 1 to `n` with an initial `running_sum` added -/
partial def sum_till_init (n : Nat) (running_sum : Nat) : Nat :=
  if n == 0 then
    running_sum
  else
    sum_till_init (n - 1) (n + running_sum)
    -- call `sum_till` from within `sum_till`

/-
It's a good idea to evaluate this function by hand for a small
input like `sum_till_init 4 0`, to understand how it works.
-/

#check sum_till_init
#eval sum_till_init 4 0

#check sum_till_init
#eval sum_till_init 100 0

/-
**Note**: We have to use the `partial` keyword in front of `def`
since Lean is not sure whether this would terminate or not.
`partial` tells it to not worry about that and run it anyway.
There is a way to write this such that termination is proven,
and we'll get to it soon.
-/

/-- Sum all numbers from 1 to `n` -/
def sum_till (n : Nat) : Nat :=
  sum_till_init n 0
  -- we set the initial `running_sum` in `sum_till_init` to 0

-- We are defining the value of `sum_till n` to be `sum_till_init n 0`

#check sum_till
#eval sum_till 4

#check sum_till
#eval sum_till 100

/-!
# Exercises

Do evaluate your functions on sufficient number of test inputs.

## Normal

1. Define a `Pow` function that takes in naturals `a` and `b` and
  raises `a` to the power `b`.

2. Define an `is_div_by` function that takes in naturals `a` and `b`
  and checks if `a` is divisible by `b`.

3. Define a `NAND` function that takes in two boolean expressions
  and calculates their `NAND` (`NAND a b = NOT (a AND b)`).

4. Define the functions `AndN` and `OrN` that implement `&&` and `||`
  on two boolean expressions using ONLY the `NAND` function above.

5. Define a `trichotomy` function that takes in an integer and
  evaluates to the strings "positive", "negative" or "zero" depending
  on the integer (you can nest an if-else inside an if-else).

6. Define an `append_with_space` function that takes in 2 strings
  and appends them with a whitespace in between (use the in-built
  `String.append` function).

7. Define an `append3` function that takes in 3 strings and
  appends all 3 with a whitespace between each of them.

## Medium

8. Define a `factorial` function that calculates the
  factorial of a natural number.

9. Define a `collatz?` function that checks whether the
  Collatz Conjecture holds for a positive number by evaluating
  to "Zero is not positive" (if input is zero) or "Yes, Collatz
  holds" or "You just won the Fields Medal".

10. Define a `collatz_seq_length` function that gives the length of
  the Collatz sequence for a positive number (give 0 for 0).

11. Define an `is_prime?` function that checks whether a natural
  number is prime or not.

12. Define an `f_sum` function that takes in a `Nat → Nat` function
  and a number `n`, and calculates `(f 0) + ... + (f n)`.
  Using this, create a function `sq_sum` that given an `n`,
  calculates `0 ^ 2 + ... + n ^ 2`.

-/
