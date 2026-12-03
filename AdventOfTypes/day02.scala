// filipondios@03/12/2026
// Given the following definition:
// type Not a = a -> Void
//
// And three function signatures:
// puzzle1 :: a -> Not (Not a)
// puzzle2 :: Not (Not a) -> a
// puzzle3 :: Not (Not (Not a)) -> Not a
//
// Your challenge:
// 1. Determine which functions can be implemented.
// 2. Implement them wherever possible.
// 3. Prove why the remaining function cannot be implemented.
// 4. Explain what this reveals about classical and constructive logic.
//
// sol: We cannot implement the puzzle 2 function because it would take
// a function that takes another function `A => Nothing` and returns `Nothing`,
// and we want a value A. To use `input`, we need to give it
// a function of type `A => Nothing`, but we need an A in order to
// return a `Nothing`. However, getting an A is precisely what we want
// to do, so we are stuck in a circle.
//
// That is why, in constructive logic, you cannot conclude that a
// value of A exists simply because its negation would lead to a contradiction.

type Not[A] = A => Nothing

def puzzle1[A](input: A): Not[Not[A]] =
  (f: Not[A]) => ???

def puzzle2[A](input: Not[Not[A]]): A =
  throw Exception("Not possible")

def puzzle3[A](input: Not[Not[Not[A]]]): Not[A] =
  (a: A) => input(puzzle1(a))
