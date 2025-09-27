main :: IO ()
main = do
  print $ insertsort [2,3,6,1,4,2,6,8,5,66,33,1000,0,4]

insertsort :: (Ord a) => [a] -> [a]
-- insertsort []     = []
-- insertsort (x:xs) = insert x (insertsort xs)
insertsort = foldr insert []

insert :: (Ord a) => a -> [a] -> [a]
insert x [] = [x]
insert x (y:ys)
  | x <= y     = x : y : ys
  | otherwise = y : insert x ys