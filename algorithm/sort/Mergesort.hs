main :: IO ()
main = do 
  print $ mergesort [1,4,6,8,5,3,5,11,5,2,7,19,3,100]

mergesort :: (Ord a) => [a] -> [a]
mergesort [] = []
mergesort [x] = [x]
mergesort xs = 
  let (left, right) = splitAt ((length xs + 1) `div` 2) xs
  in merge (mergesort left) (mergesort right)

merge :: (Ord a) => [a] -> [a] -> [a]
merge [] ys  = ys
-- 要素数が1の配列の分割結果は右側が空配列になる。
-- splitAt 1 [1] >> ([1],[])
-- そのため、第2引数が空配列であれば第1引数をそのまま返す。
merge xs [] = xs 
merge (x:xs) (y:ys)
  | x < y  = x : merge xs (y:ys)
  | y <= x = y : merge (x:xs) ys 
