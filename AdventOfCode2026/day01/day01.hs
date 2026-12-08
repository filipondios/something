module Main where
import qualified Data.Map as Map
import Data.ByteString.Char8 (readInt, pack)
import Data.List (sortBy)
import Text.Read (readMaybe)
import Data.Maybe (fromMaybe)
import Control.Exception (assert)

readLines :: FilePath -> IO[String]
readLines fs = lines <$> readFile fs

-- build a map of string frecuencies
idsFreq :: [String] -> Map.Map String Int
idsFreq ids = foldl' (\map e ->
    Map.insertWith (+) e 1 map) Map.empty ids

-- extract the top 3 most frequent strings in a map
topIds :: Map.Map String Int -> [String]
topIds ids = take 3 $ map (\(x,_) -> x) $
    sortBy (\(_,x) (_,y) -> compare (-x) (-y)) (Map.toList ids)

-- extract the top 3 least frequent strings in a map
botIds :: Map.Map String Int -> [String]
botIds ids = take 3 $ map (\(x,_) -> x) $
    sortBy (\(_,x) (_,y) -> compare x y) (Map.toList ids)

multIds :: [String] -> Int
multIds ids = foldl' (\s e -> s*e) 1 $
    map (\x-> fromMaybe 1 (fst <$> readInt (pack x))) ids

part1 :: FilePath -> IO Int
part1 = fmap (multIds . topIds . idsFreq) . readLines

part2 :: FilePath -> IO Int
part2 = fmap (multIds . botIds . idsFreq) . readLines


main :: IO ()
main = do
    let input1 = ["57", "57", "55", "57", "76", "78", "57", "45", "43", "78", "43", "76", "43", "78", "57", "45", "57", "76", "43", "43", "76"]
    let output1 = Map.fromList [("57", 6), ("55", 2), ("76", 4), ("78", 3), ("45", 2), ("43", 5)]
    let output2 = ["57", "43", "76"]
    let output3 = ["55", "45", "78"]

    -- Test & run part 1 (most common ids)
    let map1 = idsFreq input1
    let vec1 = topIds output1
    let mult1 = multIds output2
    out1 <- part1 "input.txt"
    putStrLn ("Part1 (Test): " ++ (show map1) ++ " -> " ++ (show vec1) ++ " -> " ++ (show mult1))
    putStrLn ("Part1 (Out): " ++ (show out1))

    -- Test & run part 2 (least common ids)
    let vec2 = botIds output1
    let mult2 = multIds output3
    out2 <- part2 "input.txt"
    putStrLn ("Part2 (Test): " ++ (show map1) ++ " -> " ++ (show vec2) ++ " -> " ++ (show mult2))
    putStrLn ("Part2 (Out): " ++ (show out2))
