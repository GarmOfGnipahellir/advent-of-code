import System.IO
import Data.List

main = do
    h <- openFile "ex" ReadMode
    contents <- hGetContents h
    let nums = map read (lines contents) :: [Int]
    putStrLn (show nums)
