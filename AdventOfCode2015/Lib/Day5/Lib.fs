namespace AdventOfCode2015

module Day5 =
 
  module Part1 = 

    let isVowel c = 
      match c with
      | 'a'
      | 'e'
      | 'i'
      | 'o'
      | 'u' -> true
      | _   -> false
  
    let isEvil pair =
      match pair with
      | ('a', 'b')
      | ('c', 'd')
      | ('p', 'q')
      | ('x', 'y') -> true 
      | _ -> false
  
    (* 3*O(n) solution :(
    let isNiceString (s: string) =
      let vowels = Regex(@"[aeiou]", RegexOptions.Compiled)
      let twice  = Regex(@"(.)\1", RegexOptions.Compiled)
      let contains = Regex(@"ab|cd|pq|xy")
      (vowels.Count(s) >= 3) && twice.IsMatch(s) && (contains.IsMatch(s) |> not)*)

    // O(n) solution 
    let isNiceString (s: string) =
      let mutable vowels = 0 
      let mutable twice = false
      let mutable evilPair = false
      let mutable i = 1
  
      if s[0] |> isVowel then
        vowels <- vowels + 1
      else ()

      while (not evilPair) && (i < s.Length) do
        let prevchar = s[i-1]
        let char = s[i]

        if char |> isVowel then
          vowels <- vowels + 1
        else ()

        if char = prevchar then 
          twice <- true 
        else 
          if isEvil (prevchar, char) then
            evilPair <- true
          else ()
        i <- i + 1
      (vowels >= 3) && twice && (not evilPair)


    let calculateTotalNiceStrings (stringList: string array) = 
      stringList |> Array.fold (fun acc (s: string) -> 
        if s |> isNiceString
          then acc + 1
          else acc
      ) 0
  
  module Part2 = 

    let isNiceString' (s: string) =
      let mutable pairs: Set<char*char> = Set.empty;
      let mutable lastPair = ('@','@')
      let mutable rule2 = false;
      let mutable rule1 = false;
      let mutable i = 1

      while i <= s.Length - 1 do 
        let pair = (s[i-1], s[i])

        if (not rule1) && (pair <> lastPair) then
          if pairs.Contains(pair) then
            rule1 <- true
          else 
            pairs <- pairs.Add(pair)
        lastPair <- pair

        if (i < s.Length - 1) && (s[i-1] = s[i+1]) then
          rule2 <- true
        i <- i + 1
      rule1 && rule2

    let calculateTotalNiceStrings' (stringList: string array) = 
      stringList |> Array.fold (fun acc (s: string) -> 
        if s |> isNiceString'
          then acc + 1
          else acc
      ) 0

