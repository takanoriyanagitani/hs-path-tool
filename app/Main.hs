module Main (main) where

import PathTool (Converter, args2arg, toConverter)
import System.Environment (getArgs)
import System.IO (isEOF)

-- | Displays usage information for the tool.
usage :: String
usage =
    unlines
        [ "Usage: hs-path-tool <flag>"
        , ""
        , "Available flags:"
        , "  -d                    : Extract directory name"
        , "  -e                    : Extract extension"
        , "  -f                    : Extract file name"
        , "  -b                    : Extract base name"
        , "  -n                    : Normalize path"
        , "  -E                    : Drop one extension"
        , "  --all-extensions      : Extract all extensions"
        , "  --drop-all-extensions : Drop all extensions"
        , "  -h                    : Show this help message"
        ]

-- | Retrieves a single command-line argument.
getArg :: IO (Maybe String)
getArg = do
    args :: [String] <- getArgs
    return $ args2arg args

-- | Converts a String (representing a command-line flag) into an Either String Converter.
arg2converter :: String -> Either String Converter
arg2converter = toConverter

-- | A newtype wrapper for the end-of-file state.
newtype IsEof = IsEof Bool

-- | The main processing loop.
loop :: Converter -> IsEof -> IO ()
loop _ (IsEof True) = return ()
loop converter (IsEof False) = do
    path :: String <- getLine
    putStrLn $ converter path
    eof :: Bool <- isEOF
    loop converter (IsEof eof)

-- | Kicks off the processing loop or prints an error.
run :: Either String Converter -> IO ()
run (Right converter) = do
    eof :: Bool <- isEOF
    loop converter (IsEof eof)
run (Left err) = putStrLn $ "Error: " ++ err ++ "\n" ++ usage

-- | Handles the command-line argument: shows help, prints usage, or runs the converter.
handleArg :: Maybe String -> IO ()
handleArg Nothing = putStr usage
handleArg (Just "-h") = putStr usage
handleArg (Just flag) = run $ arg2converter flag

main :: IO ()
main = do
    mFlag :: Maybe String <- getArg
    handleArg mFlag
