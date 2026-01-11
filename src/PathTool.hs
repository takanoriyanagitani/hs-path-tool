module PathTool (
    Converter,
    toConverter,
    args2arg,
) where

import System.FilePath (dropExtension, dropExtensions, normalise, takeBaseName, takeDirectory, takeExtension, takeExtensions, takeFileName)

-- | Converter is a function that transforms a FilePath.
type Converter = FilePath -> FilePath

-- | Converts a flag string to a Converter (a function).
toConverter :: String -> Either String Converter
toConverter "-d" = Right takeDirectory
toConverter "-e" = Right takeExtension
toConverter "-f" = Right takeFileName
toConverter "-b" = Right takeBaseName
toConverter "-n" = Right normalise
toConverter "-E" = Right dropExtension
toConverter "--all-extensions" = Right takeExtensions
toConverter "--drop-all-extensions" = Right dropExtensions
toConverter flag = Left $ "Unknown flag: " ++ flag

{- | Extracts a single argument from a list of arguments.
Returns 'Just arg' if exactly one argument is present, 'Nothing' otherwise.
-}
args2arg :: [String] -> Maybe String
args2arg [arg] = Just arg
args2arg _ = Nothing
