module Sparrow.Core.Config (
    Config (..),
    Library (..),
    Loop (..),
    Interval,
    Quality (..),
    mkInterval,
    intervalDuration,
) where

import Data.Time.Clock (NominalDiffTime)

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

mkInterval :: Int -> Maybe Interval
mkInterval n
    | n > 0 = Just (Interval (fromIntegral n))
    | otherwise = Nothing

intervalDuration :: Interval -> NominalDiffTime
intervalDuration (Interval d) = d
