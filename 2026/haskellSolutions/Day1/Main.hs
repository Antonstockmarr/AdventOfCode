import Data.List (sortOn, nub)
import Data.Ord (Down(..))

main :: IO ()
main = do
  input <- readFile "Day1/data.txt"
  let ls = lines input
  let nums = map read ls :: [Int]

  let counted = countAll nums :: [(Int, Int)]
  let result = compute (map fst $ sortOn (Down . snd) counted)
  print result

  let secondResult = compute (map fst $ sortOn snd counted)
  print secondResult

compute :: Num a => [a] -> a
compute x = product $ take 3 x

count :: Eq a => a -> [a] -> Int
count x = length . filter (x==)

countAll :: (Eq a) => [a] -> [(a, Int)]
countAll ls = map (\x -> (x, count x ls)) (nub ls)