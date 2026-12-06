module Day02Spec (testsDay2) where

import Test.HUnit
import Day02 (part1, part2) 

testInput :: String
testInput = "57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76" 

testsDay2 :: Test
testsDay2 = TestList
    [ "Part 1" ~: 0 ~=? part1 testInput
    , "Part 2" ~: 0 ~=? part2 testInput
    ]