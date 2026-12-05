module Day01 where
import Data.List (nub)

part1 :: String -> Int
part1 input = findAnswer (parseInput input) findMaxCountedTopThree

part2 :: String -> Int
part2 input = findAnswer (parseInput input) findMinCountedTopThree

parseInput :: String -> [Int]
parseInput input = map read (lines input) :: [Int]

findAnswer :: [Int] -> ([(Int, Int)] -> [(Int, Int)] -> [(Int, Int)]) -> Int
findAnswer numbers fnTopThree =
    let counts = countNumbers numbers (nub numbers)
        (x:y:z:[]) = fnTopThree counts []
    in fst x * fst y * fst z

countNumbers :: [Int] -> [Int] -> [(Int, Int)]
countNumbers _ [] = []
countNumbers numbers (x:xs) = [(x, length (filter (== x) numbers))] ++ (countNumbers numbers xs)

findMinCountedTopThree :: [(Int, Int)] -> [(Int, Int)] -> [(Int, Int)]
findMinCountedTopThree [] [] = []
findMinCountedTopThree [] topThree = topThree
findMinCountedTopThree (x:xs) [] = findMinCountedTopThree xs [x]
findMinCountedTopThree (x:xs) (y:z:u:_)
    | snd x <= snd y = findMinCountedTopThree xs [x, y, z]
    | snd x <= snd z = findMinCountedTopThree xs [y,x,z]
    | snd x <= snd u = findMinCountedTopThree xs [y,z,x]
    | otherwise      = findMinCountedTopThree xs [y,z,u]
findMinCountedTopThree (x:xs) (y:z:[])
    | snd x <= snd y = findMinCountedTopThree xs [x, y, z]
    | snd x <= snd z = findMinCountedTopThree xs [y, x, z]
    | otherwise      = findMinCountedTopThree xs [y, z, x]
findMinCountedTopThree (x:xs) (y:[])
    | snd x <= snd y = findMinCountedTopThree xs [x, y]
    | otherwise      = findMinCountedTopThree xs [y, x]

findMaxCountedTopThree :: [(Int, Int)] -> [(Int, Int)] -> [(Int, Int)]
findMaxCountedTopThree [] [] = []
findMaxCountedTopThree [] topThree = topThree
findMaxCountedTopThree (x:xs) [] = findMaxCountedTopThree xs [x]
findMaxCountedTopThree (x:xs) (y:z:u:_)
    | snd x >= snd y = findMaxCountedTopThree xs [x, y, z]
    | snd x >= snd z = findMaxCountedTopThree xs [y, x, z]
    | snd x >= snd u = findMaxCountedTopThree xs [y, z, x]
    | otherwise      = findMaxCountedTopThree xs [y, z, u]
findMaxCountedTopThree (x:xs) (y:z:[])
    | snd x >= snd y = findMaxCountedTopThree xs [x, y, z]
    | snd x >= snd z = findMaxCountedTopThree xs [y, x, z]
    | otherwise      = findMaxCountedTopThree xs [y, z, x]
findMaxCountedTopThree (x:xs) (y:[]) 
    | snd x > snd y = findMaxCountedTopThree xs [x, y]
    | otherwise     = findMaxCountedTopThree xs [y, x]