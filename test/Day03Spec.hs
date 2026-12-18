module Day03Spec (testsDay3) where

import Day03 (checkSquares, createExtendedMap, findTrees, part1)
import Test.HUnit
  ( Test (TestCase, TestList),
    assertFailure,
    (@=?),
    (~:),
    (~=?),
  )

testInputOneSquare :: [String]
testInputOneSquare =
  [ unlines
      [ "#...#",
        ".....",
        ".....",
        ".....",
        "#...#"
      ],
    unlines
      [ ".#..#",
        ".....",
        ".....",
        ".#..#",
        "....."
      ],
    unlines
      [ ".....",
        ".....",
        ".##..",
        ".##..",
        "....."
      ],
    unlines
      [ "#.###",
        ".##.#",
        "##.##",
        ".#.#.",
        ".##.#"
      ]
  ]

testInputTwoSquares :: [String]
testInputTwoSquares =
  [ unlines
      [ "#..#",
        ".##.",
        ".##.",
        "#..#"
      ],
    unlines
      [ "#...#",
        ".....",
        "..#.#",
        ".....",
        "#.#.#"
      ],
    unlines
      [ "#...#..",
        ".......",
        "..#...#",
        ".......",
        "#...#..",
        ".......",
        "..#...#"
      ],
    unlines
      [ ".##..",
        ".##.#",
        ".....",
        "#.##.",
        "..##."
      ]
  ]

testInputFiveSquares :: String
testInputFiveSquares =
  unlines
    [ "#.#.#",
      ".....",
      "#.#.#",
      ".....",
      "#.#.#"
    ]

testInputThirtySquares :: String
testInputThirtySquares =
  unlines
    [ "#####",
      "#####",
      "#####",
      "#####",
      "#####"
    ]

testsDay3 :: Test
testsDay3 =
  TestList
    [ "Part 1 - example one square maps" ~: [1, 1, 1, 1] ~=? [part1 map | map <- testInputOneSquare],
      "Part 1 - example two square maps" ~: [2, 2, 2, 2] ~=? [part1 map | map <- testInputTwoSquares],
      "Part 1 - example five square map" ~: 5 ~=? part1 testInputFiveSquares,
      "Part 1 - example thirty square map" ~: 30 ~=? part1 testInputThirtySquares,
      "Find trees returns empty list for empty grid" ~: [] ~=? findTrees [],
      "Find trees returns all trees in grid" ~: [(0, 0), (1, 1), (3, 3)] ~=? findTrees [('#', (0, 0)), ('.', (0, 1)), ('#', (1, 1)), ('#', (3, 3)), ('.', (3, 2))],
      "Create extended map returns empty list for empty grid" ~: [] ~=? createExtendedMap [] 0,
      "Create extended map returns extended grid having coordinates" ~: [('.', (0, 0)), ('#', (1, 0)), ('.', (2, 0)), ('#', (0, 1)), ('.', (1, 1)), ('.', (2, 1))] ~=? createExtendedMap [".#.", "#.."] 0,
      "Check squares returns zero for empty grid" ~: 0 ~=? checkSquares [],
      "Check squares returns zero for empty grid" ~: 2 ~=? checkSquares [(0, 0), (1, 0), (4, 0), (0, 1), (2, 1), (2, 2), (3, 1), (3, 2), (0, 4), (4, 4)],
      "Part 1 - final answer"
        ~: TestCase
        $ do
          input <- readFile "inputs/day03.txt"
          405 @=? part1 input
    ]
