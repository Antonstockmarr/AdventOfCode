import Data.Maybe (fromMaybe)
import Data.List (sortOn, nub)
import Data.Ord (Down(..))

main :: IO ()
main = do
  input <- readFile "Day2/data.txt"

  let counts = countAll $ map colorValue input
  let total = travel (0, 1, counts)

  print total

representations :: [(Char, Int)]
representations = [('r', 1), ('o', 2), ('y', 3), ('g', 4), ('b', 5), ('v', 6)]

colorValue :: Char -> Int
colorValue x = fromMaybe 0 $ lookup x representations

distance :: (Int, Int) -> Int
distance (currentWaypoint, target) = ((target - currentWaypoint) `mod` 6) + (if currentWaypoint == target then 6 else 0)

count :: Eq a => a -> [a] -> Int
count x = length . filter (x==)

countAll :: (Eq a) => [a] -> [(a, Int)]
countAll ls = map (\x -> (x, count x ls)) (nub ls)

travel :: (Int, Int, [(Int, Int)]) -> (Int)
travel (steps, currentWaypoint, []) = steps
travel (steps, currentWaypoint, options) =
    let sortedOptions = sortOn (Down . \(waypoint, count) -> distance (currentWaypoint, waypoint)) options
        (target, _) = head sortedOptions
        options' = filter ((/= 0) . snd) $ fmap (subtract 1) (head sortedOptions) : drop 1 sortedOptions
        steps' = steps + distance (currentWaypoint, target) 
    in travel (steps', target, options')