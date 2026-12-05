module Main where

import Test.HUnit
import Day01Spec (tests)

main :: IO ()
main = do
    counts <- runTestTT tests
    
    if errors counts + failures counts == 0
        then putStrLn "All tests passed!"
        else fail "Some tests failed."
