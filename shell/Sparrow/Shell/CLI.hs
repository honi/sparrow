module Sparrow.Shell.CLI (main) where

import Data.Text.IO qualified as Text
import Options.Applicative
import Sparrow.Core.Greeting (greeting)
import Sparrow.Shell.WebUI qualified as WebUI

data Command = WebUI

main :: IO ()
main = do
    chosen <- execParser parserInfo
    case chosen of
        Nothing -> Text.putStrLn (greeting "CLI")
        Just WebUI -> WebUI.run

parserInfo :: ParserInfo (Maybe Command)
parserInfo =
    info
        (commandParser <**> helper)
        (fullDesc <> progDesc "Download movies and TV shows through torrents")

commandParser :: Parser (Maybe Command)
commandParser =
    optional . hsubparser $
        command "web-ui" (info (pure WebUI) (progDesc "Run the web UI server"))
