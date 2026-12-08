module Day01Spec (testsDay1) where

import Test.HUnit
import Day01 (part1, part2, findMaxCountedTopThree, findMinCountedTopThree, countNumbers)

testInput :: String
testInput = "57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76" 

testsDay1 :: Test
testsDay1 = TestList
    [ "Part 1" ~: 186276 ~=? part1 testInput
    , "Part 2" ~: 193050 ~=? part2 testInput
    , "Find max counted top three" ~: [(57, 6), (67, 4), (43, 4)] ~=? findMaxCountedTopThree [(57, 6), (55, 1), (43, 4), (78, 3), (45, 2), (67, 4)] []
    , "Find min counted top three" ~: [(55, 1), (45, 2), (78, 3)] ~=? findMinCountedTopThree [(57, 6), (55, 1), (43, 4), (78, 3), (45, 2), (67, 4)] []
    , "Count nunbers in list" ~: [(1,1),(2,3),(3,2),(5,1),(6,1),(7,1),(8,1),(9,4)] ~=? countNumbers [1,2,2,2,3,3,5,6,7,8,9,9,9,9] [1,2,3,5,6,7,8,9]
    , "Part 1 - final answer" ~: TestCase $ do
        input <- readFile "inputs/day01.txt"
        392977760 @=? part1 input 
    , "Part 2 - final answer" ~: TestCase $ do
        input <- readFile "inputs/day01.txt"
        93999312 @=? part2 input 
    ]