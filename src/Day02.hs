module Day02 where

part1 :: String -> String -> Int
part1 program (x:xs) = calculateDistance program (xs ++ [x]) 1 0

part2 :: String -> Int
part2 input = 0 

calculateDistance :: String -> String -> Int -> Int -> Int
calculateDistance [] _ _ totalDistance = totalDistance
calculateDistance _ [] _ totalDistance = totalDistance
calculateDistance (x:xs) (y:ys) currentDistance totalDistance 
    | x == y    = calculateDistance xs (ys ++ [y]) 1 (totalDistance + currentDistance)
    | otherwise = calculateDistance ([x] ++ xs) (ys ++ [y]) (currentDistance + 1) totalDistance