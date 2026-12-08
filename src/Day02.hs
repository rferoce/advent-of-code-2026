module Day02 where
import Data.List (nub)

part1 :: String -> String -> Int
part1 _ [] = 0
part1 [] _ = 0
part1 program (x:xs) = calculateDistance program (xs ++ [x]) 1 0

part2 :: String -> String ->Int
part2 _ [] = 0
part2 [] _ = 0
part2 program (x:xs) = calculateLongestDistance program (xs ++ [x]) 0

calculateDistance :: String -> String -> Int -> Int -> Int
calculateDistance [] _ _ totalDistance = totalDistance
calculateDistance _ [] _ totalDistance = totalDistance
calculateDistance (x:xs) (y:ys) currentDistance totalDistance 
    | x == y    = calculateDistance xs (ys ++ [y]) 1 (totalDistance + currentDistance)
    | otherwise = calculateDistance ([x] ++ xs) (ys ++ [y]) (currentDistance + 1) totalDistance
    
calculateLongestDistance :: String -> String -> Int -> Int
calculateLongestDistance [] _ totalDistance = totalDistance
calculateLongestDistance _ [] totalDistance = totalDistance
calculateLongestDistance xs ys totalDistance = do
    let uniqueChars = nub xs
    let (char, distance) = findLongestDistance uniqueChars ys
    calculateLongestDistance (removeChar char xs) (moveDistance distance ys) (totalDistance + distance)

findLongestDistance :: String-> String -> (Char, Int)
findLongestDistance xs ys = do
    let distances = map (\c -> (c, (calculateDistance [c] ys 1 0))) xs 
    foldl (\maxChar x -> if (snd x) >= (snd maxChar) then x else maxChar) (head distances) distances

removeChar :: Char -> String -> String
removeChar _ [] = []
removeChar c (x:xs)
    | c == x    = xs
    | otherwise = x : removeChar c xs

moveDistance :: Int -> String -> String
moveDistance _ [] = error "Cannot move distance on an empty list"
moveDistance n (x:xs)
    | n < 0 = error "Distance cannot be negative"
    | n == 0 = x:xs
    | otherwise = moveDistance (n - 1) (xs ++ [x])