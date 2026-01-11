module PathToolSpec (spec) where

import PathTool (args2arg, toConverter)
import Test.Hspec

-- Helper to test converters
testConverter :: String -> FilePath -> FilePath -> Expectation
testConverter flag input expected =
    case toConverter flag of
        Right converter -> converter input `shouldBe` expected
        Left err -> expectationFailure $ "toConverter failed for flag '" ++ flag ++ "': " ++ err

spec :: Spec
spec = do
    describe "args2arg" $ do
        it "returns Just the argument when there is exactly one" $
            args2arg ["one"] `shouldBe` Just "one"
        it "returns Nothing when there are no arguments" $
            args2arg [] `shouldBe` Nothing
        it "returns Nothing when there are multiple arguments" $
            args2arg ["one", "two"] `shouldBe` Nothing

    describe "toConverter" $ do
        let testPath = "/path/to/file.txt"
        let multiExtPath = "/path/to/archive.tar.gz"

        it "handles -d flag" $
            testConverter "-d" testPath "/path/to"

        it "handles -e flag" $
            testConverter "-e" testPath ".txt"

        it "handles -f flag" $
            testConverter "-f" testPath "file.txt"

        it "handles -b flag" $
            testConverter "-b" testPath "file"

        it "handles -E flag" $
            testConverter "-E" testPath "/path/to/file"

        it "handles --all-extensions flag on a multi-extension file" $
            testConverter "--all-extensions" multiExtPath ".tar.gz"

        it "handles --drop-all-extensions flag on a multi-extension file" $
            testConverter "--drop-all-extensions" multiExtPath "/path/to/archive"

        it "returns an error for an unknown flag" $
            case toConverter "--unknown" of
                Left err -> err `shouldBe` "Unknown flag: --unknown"
                Right _ -> expectationFailure "Expected Left, but got Right"
