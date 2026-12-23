module Sparrow.Shell.ConfigSpec (spec) where

import Data.ByteString qualified as ByteString
import Data.Either (isRight)
import Sparrow.Shell.Config (ConfigError (..), loadConfig)
import System.FilePath ((</>))
import System.IO.Temp (withSystemTempDirectory)
import Test.Hspec

spec :: Spec
spec =
    describe "loadConfig" $ do
        it "returns the config from a valid file" $ do
            result <- loadConfig "config.example.toml"
            result `shouldSatisfy` isRight
        it "returns ConfigNotFound for a missing file" $
            withSystemTempDirectory "sparrow" $
                \dir -> do
                    let path = dir </> "config.toml"
                    result <- loadConfig path
                    result `shouldBe` Left (ConfigNotFound path)
        it "returns ConfigInvalid for invalid UTF-8" $
            withSystemTempDirectory "sparrow" $
                \dir -> do
                    let path = dir </> "config.toml"
                    ByteString.writeFile path "\xff"
                    result <- loadConfig path
                    result `shouldSatisfy` isConfigInvalid

isConfigInvalid :: Either ConfigError a -> Bool
isConfigInvalid (Left (ConfigInvalid _)) = True
isConfigInvalid _ = False
