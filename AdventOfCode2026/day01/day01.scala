import scala.util.Using
import scala.io.Source

def readLines(path: String): Vector[String] =
  // reads the lines of a file and returns its string lines
  Using.resource(Source.fromFile(path, "UTF-8")): source =>
    source.getLines().toVector

def ids_freq(ids: Vector[String]): Map[String, Int] =
  // builds a map of frequencies of each string
  val clean = ids.map(s => s.trim())
  clean.groupMapReduce(identity)(_ => 1)(_ + _)

def top_ids(ids: Map[String, Int]): Vector[String] =
  // extracts the top 3 most frequent strings in a map
  ids.toVector.sortBy(x => -x._2).map(x => x._1).slice(0, 3)

def bot_ids(ids: Map[String, Int]): Vector[String] =
  // extracts the top 3 least frequent strings in a map
  ids.toVector.sortBy(x => x._2).map(x => x._1).slice(0, 3)

def mult_ids(ids: Vector[String]): Int =
  // builds the multiplication of all numbers in a list
  ids.map((id: String) => id.toIntOption.getOrElse(1))
    .reduce((x: Int, y: Int) => x * y)


@main def run(): Unit =
  val inputp1 = Vector("57", "57", "55", "57", "76", "78",
    "57", "45", "43", "78", "43", "76", "43", "78", "57",
    "45", "57", "76", "43", "43", "76")
  val output1 = Map("57" -> 6, "55" -> 2, "76" -> 4,
    "78" -> 3, "45" -> 2, "43" -> 5)
  val output2 = Vector("57", "43", "76")
  val output3 = Vector("55", "45", "78")

  val map1 = ids_freq(inputp1)
  val vec1 = top_ids(output1)
  val mult1 = mult_ids(output2)
  val out1 = mult_ids(top_ids(ids_freq(readLines("input.txt"))))
  println(s"Part 1 (Test): ${map1} -> ${vec1} -> ${mult1}")
  println(s"Part 1 (Out): ${out1}")

  val vec2 = bot_ids(output1)
  val mult2 = mult_ids(output3)
  val out2 = mult_ids(bot_ids(ids_freq(readLines("input.txt"))))
  println(s"Part 2 (Test): ${map1} -> ${vec2} -> ${mult2}")
  println(s"Part 2 (Out): ${out2}")
