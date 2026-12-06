module Main where

import qualified Day01
import qualified Day02

main :: IO ()
main = do
    inputDay1 <- readFile "inputs/day01.txt"
    inputDay2 <- readFile "inputs/day02.txt"

    putStrLn "Advent of Code 2026"
    putStrLn "-------------------"

    putStrLn $ "Day 1 - Part 1: " ++ show (Day01.part1 inputDay1)
    putStrLn $ "Day 1 - Part 2: " ++ show (Day01.part2 inputDay1)
    putStrLn $ "Day 2 - Part 1: " ++ show (Day02.part1 "roygbv" inputDay2)
    putStrLn $ "Day 2 - Part 2: " ++ show (Day02.part2 inputDay2)