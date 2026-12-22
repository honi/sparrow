module Sparrow.Core.Greeting (greeting) where

import Data.Text (Text)

-- | The message each interface prints until Sparrow does real work.
greeting :: Text -> Text
greeting interface = "Hello from the Sparrow " <> interface <> "!"
