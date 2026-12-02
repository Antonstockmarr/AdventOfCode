import Data.Maybe (fromMaybe)

main :: IO ()
main = do
  input <- readFile "Day2/data.txt"

  let (total, _) = foldl travel (0, 1) input

  print total

representations :: [(Char, Int)]
representations = [('r', 1), ('o', 2), ('y', 3), ('g', 4), ('b', 5), ('v', 6)]

colorValue :: Char -> Int
colorValue x = fromMaybe 0 $ lookup x representations

travel :: (Int, Int) -> Char -> (Int, Int)
travel (steps, currentWaypoint) target =
    let value = colorValue target
        steps' = steps + ((value - currentWaypoint) `mod` 6) + (if currentWaypoint == value then 6 else 0)
    in (steps', value)