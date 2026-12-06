module Day02Spec (testsDay2) where

import Test.HUnit
import Day02 (part1, part2, calculateDistance) 

robotProgram :: String
robotProgram = "roygbv"

testsDay2 :: Test
testsDay2 = TestList
    [ "Part 1 - example obbvb"  ~: 16 ~=? part1 "obbvb" robotProgram
    , "Part 1 - example roygbv" ~: 11 ~=? part1 "roygbv" robotProgram
    , "Part 1 - example vbgyor" ~: 30 ~=? part1 "vbgyor" robotProgram
    , "Part 1 - example vvvvvv" ~: 35 ~=? part1 "vvvvvv" robotProgram
    , "Calculate distance returns total distance for empty program" ~: 16 ~=? calculateDistance "" "a" 1 16
    , "Calculate distance returns total distance for empty track" ~: 13 ~=? calculateDistance "a" "" 1 13
    , "Calculate distance returns expected output" ~: 5 ~=? calculateDistance "rob" "obr" 1 0
    , "Part 2" ~: 0 ~=? part2 robotProgram
    ]