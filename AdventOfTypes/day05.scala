// filipondios@05/12/2026
// source: https://x.com/typememetics/status/2129035025316553023
// Given the following type:
// type Puzzle a b = forall r. ((a -> r) -> r) -> (b -> r) -> r

// Is "Puzzle a b" isomorphic to "a -> b"?
// Prove the isomorphism or disprove it with the smallest
// possible counterexample.

trait Puzzle[A, B]:
  def apply[R](k: (A => R) => R)(h: B => R): R

def toPuzzle[A, B](f: A => B): Puzzle[A, B] =
  new Puzzle[A, B]:
    def apply[R](k: (A => R) => R)(h: B => R): R =
      k(a => h(f(a)))

def fromPuzzle[A, B](p: Puzzle[A, B]): A => B =
  (a: A) => p((continuation: A => B) => continuation(a))
    (identity[B])


@main def testPuzzle(): Unit =
  val f: Int => String =
    n => s"Number: $n"

  // convert A -> B into Puzzle[A, B]
  val puzzle: Puzzle[Int, String] = toPuzzle(f)
  val recovered: Int => String = fromPuzzle(puzzle)
  println(f(42))
  println(recovered(42))

  // check that both functions give the same result
  assert(f(42) == recovered(42))
  assert(f(0) == recovered(0))
  assert(f(-10) == recovered(-10))

  // check the other direction
  val puzzleAgain = toPuzzle(recovered)
  val recoveredAgain = fromPuzzle(puzzleAgain)
  assert(recoveredAgain(42) == f(42))
