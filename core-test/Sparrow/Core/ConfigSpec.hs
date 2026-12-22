module Sparrow.Core.ConfigSpec (spec) where

import Sparrow.Core.Config (intervalDuration, mkInterval)
import Test.Hspec

spec :: Spec
spec =
    describe "mkInterval" $ do
        it "rejects zero" $
            mkInterval 0 `shouldBe` Nothing
        it "rejects negative values" $
            mkInterval (-5) `shouldBe` Nothing
        it "accepts positive values" $
            (intervalDuration <$> mkInterval 60) `shouldBe` Just 60
