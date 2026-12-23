{-# LANGUAGE MultilineStrings #-}

module Sparrow.Core.ConfigSpec (spec) where

import Data.List (isInfixOf)
import Data.Text (Text)
import Data.Text qualified as Text
import Sparrow.Core.Config
import Test.Hspec

spec :: Spec
spec = do
    describe "mkInterval" $ do
        it "rejects zero" $
            mkInterval 0 `shouldBe` Nothing
        it "rejects negative values" $
            mkInterval (-5) `shouldBe` Nothing
        it "accepts positive values" $
            (intervalDuration <$> mkInterval 60) `shouldBe` Just 60

    describe "decodeConfig" $ do
        it "accepts a valid config" $
            case mkInterval 60 of
                Nothing -> expectationFailure "60 is a valid interval"
                Just i -> decodeConfig validToml `shouldBe` Right (expectedConfig i)
        it "rejects a missing key" $
            decodeConfig (Text.replace "db = \"./db.sqlite3\"" "" validToml)
                `shouldSatisfy` failsWith "missing key: db in library"
        it "rejects an extra key" $
            decodeConfig (Text.replace "[loop]" "[loop]\nextra-key = true" validToml)
                `shouldSatisfy` failsWith "unexpected key: extra-key in loop"
        it "rejects a negative interval" $
            decodeConfig (Text.replace "interval = 60" "interval = -1" validToml)
                `shouldSatisfy` failsWith "loop.interval"
        it "rejects an unknown quality" $
            decodeConfig (Text.replace "quality = \"1080p\"" "quality = \"invalid\"" validToml)
                `shouldSatisfy` failsWith "loop.quality"

failsWith :: String -> Either [String] Config -> Bool
failsWith msg (Left errors) = any (msg `isInfixOf`) errors
failsWith _ _ = False

validToml :: Text
validToml =
    """
    [library]
    db = "./db.sqlite3"
    movies = "./movies"
    tv-shows = "./tv-shows"

    [loop]
    interval = 60
    quality = "1080p"
    """

expectedConfig :: Interval -> Config
expectedConfig i =
    Config
        { library =
            Library
                { db = "./db.sqlite3"
                , movies = "./movies"
                , tvShows = "./tv-shows"
                }
        , loop =
            Loop
                { interval = i
                , quality = Q1080p
                }
        }
