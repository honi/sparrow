module Sparrow.Shell.Config (ConfigError (..), loadConfig) where

import Control.Exception (tryJust)
import Control.Monad (guard)
import Data.Bifunctor (first)
import Data.ByteString (ByteString)
import Data.ByteString qualified as ByteString
import Data.Text.Encoding (decodeUtf8')
import Sparrow.Core.Config (Config, decodeConfig)
import System.IO.Error (isDoesNotExistError)

data ConfigError
    = ConfigNotFound FilePath
    | ConfigInvalid [String]
    deriving stock (Eq, Show)

loadConfig :: FilePath -> IO (Either ConfigError Config)
loadConfig path = do
    result <- tryJust (guard . isDoesNotExistError) (ByteString.readFile path)
    case result of
        Left () -> pure (Left (ConfigNotFound path))
        Right bytes -> pure (decodeConfigBytes bytes)

decodeConfigBytes :: ByteString -> Either ConfigError Config
decodeConfigBytes bytes = do
    toml <- first (\err -> ConfigInvalid [show err]) (decodeUtf8' bytes)
    first ConfigInvalid (decodeConfig toml)
