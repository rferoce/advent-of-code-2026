module Main where

import Day01 (part1, part2)

main :: IO ()
main = do
    input <- readFile "inputs/day01.txt"

    putStrLn "Advent of Code 2026"
    putStrLn "-------------------"

    putStrLn $ "Day 1 - Part 1: " ++ show (part1 input)
    putStrLn $ "Day 1 - Part 2: " ++ show (part2 input)