# Sparrow

Movies and tv shows torrent downloader.

## Configuration

```toml
[library]
db = "./db.sqlite3"
movies = "./movies"
tv-shows = "./tv-shows"

[cron]
interval = 60

[quality]
video = 1080p

[feed]
# TBD
# https://showrss.info: I use this and provides easy to parse tv show magnet links but doesn't have old shows.

[deluge]
host = "localhost"
port = 8112
```

## Cron

Name TBD. The cron function is executed periodically and checks the feeds to find new tv show episodes and movies from the download queue.

## Library

The library database is the source of truth.
There's a command to reconcile the db with the filesystem. Useful to seed the library from existing files or to fix issues if they diverged.

TV shows are tracked in the library, so we know which new episodes or repacks to download.
Movies are first added to a download queue and then searched on the next cron execution.

## Development

The devenv config provides a deluge client and all other services needed to run and test the app during development.
This is a Haskell program, and I'm using this to learn industry-grade Haskell programming.
Uses the de-facto standard frameworks for database connections, http servers, CLIs, etc.
Follow the functional core paradigm.
Use cabal for the project setup.

## Deployment

TBD.

## CLI

```bash
sparrow doctor    # Validates config and other healthchecks.
sparrow reconcile # Syncs the library and the storage both ways.
sparrow add-tv-show <name> [--backfill] # Adds a new TV show and start downloading future episodes. With --backfill we also download all past episodes.
sparrow add-movie <name> # Adds the movie to the download queue.
```

## Web UI

```bash
sparrow web-ui
```

Runs the web UI server to use Sparrow via the browser, mobile friendly.
