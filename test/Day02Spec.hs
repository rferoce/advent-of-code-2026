module Day02Spec (testsDay2) where

import Control.Exception (SomeException (SomeException), evaluate, try)
import Day02 (calculateDistance, calculateLongestDistance, findLongestDistance, moveDistance, part1, part2, removeChar)
import Test.HUnit
  ( Test (TestCase, TestList),
    assertFailure,
    (@=?),
    (~:),
    (~=?),
  )

robotProgram :: String
robotProgram = "roygbv"

testsDay2 :: Test
testsDay2 =
  TestList
    [ "Part 1 - example obbvb" ~: 16 ~=? part1 "obbvb" robotProgram,
      "Part 1 - example roygbv" ~: 11 ~=? part1 "roygbv" robotProgram,
      "Part 1 - example vbgyor" ~: 30 ~=? part1 "vbgyor" robotProgram,
      "Part 1 - example vvvvvv" ~: 35 ~=? part1 "vvvvvv" robotProgram,
      "Calculate distance returns total distance for empty program" ~: 16 ~=? calculateDistance "" "a" 1 16,
      "Calculate distance returns total distance for empty track" ~: 13 ~=? calculateDistance "a" "" 1 13,
      "Calculate distance returns expected output" ~: 5 ~=? calculateDistance "rob" "obr" 1 0,
      "Part 2 - exmaple rybryb" ~: 32 ~=? part2 "rybryb" robotProgram,
      "Part 2 - exmaple vrvbvg" ~: 33 ~=? part2 "vrvbvg" robotProgram,
      "Part 2 - exmaple groovyyoyo" ~: 55 ~=? part2 "groovyyoyo" robotProgram,
      "Part 2 - exmaple roygbvroygbvroygbv" ~: 103 ~=? part2 "roygbvroygbvroygbv" robotProgram,
      "Calculate longest distance returns total distance for empty program" ~: 42 ~=? calculateLongestDistance "" "a" 42,
      "Calculate longest distance returns total distance for empty input" ~: 42 ~=? calculateLongestDistance "a" "" 42,
      "Calculate longest distance returns expected output" ~: 42 ~=? calculateLongestDistance "gbgrbrorr" "yobgr" 0,
      "Find longest distance returns expected output" ~: ('r', 5) ~=? findLongestDistance "ro" "oooorgrgrb",
      "Remove char returns string without the first occurrence of the character" ~: "bcdae" ~=? removeChar 'a' "bacdae",
      "Remove char returns error" ~: "abc" ~=? removeChar 'x' "abc",
      "Move distance returns error for empty list" ~: TestCase $ do
        result <-
          try (evaluate (moveDistance 1 "")) ::
            IO (Either SomeException String)
        case result of
          Left (SomeException _) -> return ()
          Right _ -> assertFailure "Expected an exception, but got a result",
      "Move distance returns error for negative distance" ~: TestCase $ do
        result <-
          try (evaluate (moveDistance (-1) "abc")) ::
            IO (Either SomeException String)
        case result of
          Left (SomeException _) -> return ()
          Right _ -> assertFailure "Expected an exception, but got a result",
      "Move distance returns expected output" ~: "dabc" ~=? moveDistance 3 "abcd",
      "Part 1 - final answer" ~: TestCase $ do
        input <- readFile "inputs/day02.txt"
        3315 @=? part1 input "roygbv",
      "Part 2 - final answer" ~: TestCase $ do
        input <- readFile "inputs/day02.txt"
        5407 @=? part2 input "roygbv"
    ]
