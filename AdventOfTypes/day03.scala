// filipondios@03/12/2026
// Given the following signature:
// puzzle :: (Either a b -> c) -> (a -> c, b -> c)
//
// Your challenge:
// 1. Implement the function.
// 2. Implement its inverse.
// 3. Prove that both compositions yield the identity.
// 4. Identify the mathematical law behind this isomorphism.
//
// sol: the law is C^(A+B) = C^A + C^B, where C^(A+B) = puzzle,
// C^A + C^B is unpuzzle and:
// - 'x' represents the type product (Scala's tuple)
// - '+' represents the type sum (Scala's Either)
// - 'X^Y' represents the group of functions from Y to X

def puzzle[A,B,C](input: Either[A,B] => C): (A => C, B => C) =
  ((a: A) => input(Left(a)), (b: B) => input(Right(b)))

def unpuzzle[A,B,C](input: (A => C, B => C)): Either[A, B] => C =
  (v: Either[A,B]) => v match
    case Left(a) => input._1(a)
    case Right(b) => input._2(b)

@main def day03(): Unit =
  // prove that f(x) works for types [A,B,C]
  var func1: Either[Int, String] => Boolean =
    value => value match
      case Left(n)  => n > 10
      case Right(s) => s.nonEmpty
  val result = puzzle(func1)

  assert(result._1(15) == true)
  assert(result._1(5) == false)
  assert(result._2("hello") == true)
  assert(result._2("") == false)

  // prove that f^-1(x) works for types [A,B,C]
  val f_tuple: (Int => String, String => String) =
    ((n: Int) => s"Number: $n", (s: String) => s"Text: $s")
  val combined = unpuzzle(f_tuple)
  assert(combined(Left(42)) == "Number: 42")
  assert(combined(Right("hello")) == "Text: hello")

  // prove that f^-1(f(x)) = x
  val func2: Either[Int, String] => String =
    value => value match
      case Left(n)  => s"Number: $n"
      case Right(s) => s"Text: $s"
  val rec_func2 = unpuzzle(puzzle(func2))

  assert(rec_func2(Left(42)) == func2(Left(42)))
  assert(rec_func2(Right("hello")) == func2(Right("hello")))

  // prove that f(f^-1(y)) = y
  val originalPair: (Int => String, String => String) =
    ((n: Int) => s"Number: $n", (s: String) => s"Text: $s")
  val reconstructedPair = puzzle(unpuzzle(originalPair))

  assert(reconstructedPair._1(42) == originalPair._1(42))
  assert(reconstructedPair._2("hello") == originalPair._2("hello"))
