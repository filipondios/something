namespace AdventOfCode2015

module Day1 =
    
    module Part1 =
        let calculateFinalFloor (path: string) =
            Array.fold (fun floor char ->
                match char with
                | '(' -> floor + 1
                | ')' -> floor - 1
                | _ -> floor
            ) 0 (path.ToCharArray()) 
            
    module Part2 = 
        let calculateBasementPosition (path: string) =
            let mutable position = 0
            let mutable floor = 0

            while position <= path.Length && floor >= 0 do
                match path[position] with 
                | '(' -> floor <- floor + 1
                | ')' -> floor <- floor - 1
                | _ -> ()
                position <- position + 1
            position
