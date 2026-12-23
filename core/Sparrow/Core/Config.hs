module Sparrow.Core.Config (
    Config (..),
    Library (..),
    Loop (..),
    Interval,
    Quality (..),
    mkInterval,
    intervalDuration,
    decodeConfig,
) where

import Data.Text (Text)
import Data.Time.Clock (NominalDiffTime)
import Toml (Result (..), decode, valueAnn)
import Toml.Schema (FromValue (..), Value' (..), failAt, parseTableFromValue, reqKey)

-- Config types.

data Config = Config
    { library :: Library
    , loop :: Loop
    }
    deriving stock (Eq, Show)

data Library = Library
    { db :: FilePath
    , movies :: FilePath
    , tvShows :: FilePath
    }
    deriving stock (Eq, Show)

data Loop = Loop
    { interval :: Interval
    , quality :: Quality
    }
    deriving stock (Eq, Show)

newtype Interval = Interval NominalDiffTime
    deriving stock (Eq, Show)

data Quality = Q720p | Q1080p | Q2160p
    deriving stock (Eq, Show)

-- Smart constructors and getters.

mkInterval :: Int -> Maybe Interval
mkInterval n
    | n > 0 = Just (Interval (fromIntegral n))
    | otherwise = Nothing

intervalDuration :: Interval -> NominalDiffTime
intervalDuration (Interval d) = d

-- Decoding.

instance FromValue Config where
    fromValue =
        parseTableFromValue
            ( Config
                <$> reqKey "library"
                <*> reqKey "loop"
            )

instance FromValue Library where
    fromValue =
        parseTableFromValue
            ( Library
                <$> reqKey "db"
                <*> reqKey "movies"
                <*> reqKey "tv-shows"
            )

instance FromValue Loop where
    fromValue =
        parseTableFromValue
            ( Loop
                <$> reqKey "interval"
                <*> reqKey "quality"
            )

instance FromValue Interval where
    fromValue v = do
        n <- fromValue v
        case mkInterval n of
            Just i -> pure i
            Nothing -> failAt (valueAnn v) "interval must be positive seconds"

instance FromValue Quality where
    fromValue (Text' _ "720p") = pure Q720p
    fromValue (Text' _ "1080p") = pure Q1080p
    fromValue (Text' _ "2160p") = pure Q2160p
    fromValue v = failAt (valueAnn v) "invalid quality, expected 720p, 1080p or 2160p"

decodeConfig :: Text -> Either [String] Config
decodeConfig toml = case decode toml of
    Failure errors -> Left errors
    Success [] config -> Right config
    Success warnings _ -> Left warnings
