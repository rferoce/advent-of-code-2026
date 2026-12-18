module Day03 where

part1 :: String -> Int
part1 input = do
  let inputLines = lines input
  let extendedMap = createExtendedMap inputLines 0
  let treeCoordinates = findTrees extendedMap
  checkSquares treeCoordinates

part2 :: String -> Int
part2 _ = 0

checkSquares :: [(Int, Int)] -> Int
checkSquares [] = 0
checkSquares ((x, y) : zs) =
  do
    let treeDistances = [(fst item - x) | item <- zs, snd item == y]
    let distancesOnYAxis = [distance | item <- zs, distance <- treeDistances, y + distance == snd item, x == fst item]
    length ([distance | item <- zs, distance <- distancesOnYAxis, item == (x + distance, y + distance)])
    + checkSquares zs

createExtendedMap :: [String] -> Int -> [(Char, (Int, Int))]
createExtendedMap [] _ = []
createExtendedMap (x : xs) lineNumber =
  [(y, (i, lineNumber)) | (y, i) <- zip x [0 .. (length x)]] ++ createExtendedMap xs (lineNumber + 1)

findTrees :: [(Char, (Int, Int))] -> [(Int, Int)]
findTrees [] = []
findTrees ((x, y) : xs) = [y | x == '#'] ++ findTrees xs
