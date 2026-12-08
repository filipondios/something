// filipondios@05/12/2026
// source: https://x.com/typememetics/status/2128683962117800013
// Given the following signature:
// puzzle :: (a -> a) -> (a -> a) -> a -> a
//
// Your challenge:
// 1. How many observationally distinct total implementations exist?
// 2. Characterize them all.
// 3. Prove that no other implementations exist.

def puzzle[A](f: (A => A), g: (A => A), x: A): A =
  throw Exception("Not implemented")

// There are infinitely many (countably infinite) observationally
// distinct total implementations. Every implementation is a finite
// sequence of applications of f and g, starting from x. Examples:

def puzzle1[A](f: (A => A), g: (A => A), x: A): A = x
def puzzle2[A](f: (A => A), g: (A => A), x: A): A = f(x)
def puzzle3[A](f: (A => A), g: (A => A), x: A): A = g(x)
def puzzle4[A](f: (A => A), g: (A => A), x: A): A = f(f(x))
def puzzle5[A](f: (A => A), g: (A => A), x: A): A = f(g(x))
def puzzle6[A](f: (A => A), g: (A => A), x: A): A = g(f(x))
def puzzle7[A](f: (A => A), g: (A => A), x: A): A = g(g(x))

// The empty sequence represents returning x without applying
// either function. For a sequence of length n, there are 2^n possible
// combinations. Since sequences can have any finite length, there are
// infinitely many possible implementations.
//
// All these implementations are observationally distinct.
// To see this, choose A = String, with:

def f(x: String): String = 'F' + x
def g(x: String): String = 'F' + x
val x = ""

// Each sequence produces a different list, so different sequences
// can be distinguished by their outputs. No other implementations exist
// because A is generic. The implementation cannot inspect values of type
// A or create arbitrary new values. It can only start with x and apply
// f and g. This can be formally justified using parametricity (the
// "theorems for free" principle).
//
// Therefore, all possible implementations are exactly the finite
// compositions of f and g, including the empty composition.
