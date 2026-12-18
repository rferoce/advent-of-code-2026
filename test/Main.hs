module Main where

import Day01Spec (testsDay1)
import Day02Spec (testsDay2)
import Day03Spec (testsDay3)
import Test.HUnit

main :: IO ()
main = do
  countsDay1 <- runTestTT testsDay1
  countsDay2 <- runTestTT testsDay2
  countsDay3 <- runTestTT testsDay3

  if errors countsDay1 + failures countsDay1 == 0
    then putStrLn "All tests from day 1 passed!"
    else fail "Some tests of day 1 failed."

  if errors countsDay2 + failures countsDay2 == 0
    then putStrLn "All tests from day 2 passed!"
    else fail "Some tests of day 2 failed."

  if errors countsDay3 + failures countsDay3 == 0
    then putStrLn "All tests from day 3 passed!"
    else fail "Some tests of day 3 failed."