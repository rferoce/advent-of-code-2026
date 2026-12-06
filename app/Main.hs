module Main where

import qualified Day01
import qualified Day02

main :: IO ()
main = do
    input <- readFile "inputs/day01.txt"

    putStrLn "Advent of Code 2026"
    putStrLn "-------------------"

    putStrLn $ "Day 1 - Part 1: " ++ show (Day01.part1 input)
    putStrLn $ "Day 1 - Part 2: " ++ show (Day01.part2 input)
    putStrLn $ "Day 2 - Part 1: " ++ show (Day02.part1 input)
    putStrLn $ "Day 2 - Part 2: " ++ show (Day02.part2 input)