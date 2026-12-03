// filipondios@03/12/2026
// Given the following signature:
// distribute :: (a, Either b c) -> Either (a, b) (a, c)
//
// Your challenge:
// 1. Implement the function.
// 2. Implement its inverse.
// 3. Prove that both compositions yield the identity.
// 4. Identify the mathematical law behind this isomorphism.
//
// sol: [[The law is distributivity of products over sums]]:
// A x (B + C) = (A x B) + (A x C) where:
//  - 'x' represents the type product (Scala's tuple)
//  - '+' represents the type sum (Scala's Either)
//
// Basically, we are saying that (A, Either[B, C]) its the same
// as Either[(A, B), (A, C)]. I've proven that when building
//
// f: A x (B + C) -> (A x B) + (A x C)
// g: (A x B) + (A x C) -> A x (B + C)
//
// And proving that f ∘ g = id and f ∘ g = id.

def distribute[A, B, C](input: (A, Either[B, C])): Either[(A, B), (A,C)] =
  input._2 match
    case Left(b) => Left((input._1, b))
    case Right(c) => Right((input._1, c))

def undistribute[A,B,C](input: Either[(A, B), (A,C)]): (A, Either[B, C]) =
  input match
    case Left((a, b)) => (a, Left(b))
    case Right((a, c)) => (a, Right(c))

@main def day01(): Unit =
  // prove that f(x) works for types [A,B,C]
  val test1 = distribute((42, Left("hello")))
  assert(test1 == Left((42, "hello")))
  val test2 = distribute((42, Right(3.14)))
  assert(test2 == Right((42, 3.14)))

  // prove that f^-1(x) works for types [A,B,C]
  val test3 = undistribute(Left((42, "hello")))
  assert(test3 == (42, Left("hello")))
  val test4 = undistribute(Right((42, 3.14)))
  assert(test4 == (42, Right(3.14)))

  // prove that f^-1(f(x)) = x
  val original1 = (42, Left("hello"))
  assert(undistribute(distribute(original1)) == original1)
  val original2 = (42, Right(3.14))
  assert(undistribute(distribute(original2)) == original2)

  // prove that f(f^-1(y)) = y
  val original3 = Left((42, "hello"))
  assert(distribute(undistribute(original3)) == original3)
  val original4 = Right((42, 3.14))
  assert(distribute(undistribute(original4)) == original4)
