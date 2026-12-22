module Sparrow.Shell.WebUI (run) where

import Data.Text.IO qualified as Text
import Sparrow.Core.Greeting (greeting)

run :: IO ()
run = Text.putStrLn (greeting "web UI")
