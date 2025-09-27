import Data.Array.IArray
import Data.Array.Unboxed

main :: IO ()
main = do
  let as = listArray @UArray (1,5) [10, 20, 30, 40, 50 :: Int]

  print $ as ! 3