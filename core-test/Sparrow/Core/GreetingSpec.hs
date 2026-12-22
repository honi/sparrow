module Sparrow.Core.GreetingSpec (spec) where

import Sparrow.Core.Greeting (greeting)
import Test.Hspec

spec :: Spec
spec =
    describe "greeting" $
        it "names the interface" $
            greeting "CLI" `shouldBe` "Hello from the Sparrow CLI!"
