# Sparrow

Sparrow downloads movies and TV shows through torrents.

## Goals

1. **Learn industry-grade Haskell.** The project exists mainly so the author can learn how Haskell is written in production. Choosing the idiomatic, production-quality approach matters more than shipping fast.
2. **Build a tool the author actually uses.** Sparrow replaces a manual workflow, so it has to be reliable and pleasant to run every day.

## How to work in this repo

- **The author writes the Haskell code.** Guide one small step at a time: say what to build and where, explain the concepts it needs, then review what the author wrote. Write Haskell code only when the author asks for it. Skip Haskell basics; the author says when an explanation covers something already known.
- **Teach while building.** When you introduce a Haskell concept, library or pattern for the first time (a monad transformer, a type class, an effect approach, a GHC extension), explain what it is, why it fits here and which alternatives exist. Recommend one alternative, and let the author choose before committing to it.
- **Use the de-facto standard libraries** for database access, HTTP servers and clients, CLI parsing, configuration and logging. Prefer what experienced Haskell teams use in production over niche or experimental libraries. When the ecosystem has several common choices, lay them out with their trade-offs.
- **Functional core, imperative shell.** Domain logic is pure and lives apart from IO. Feed scraping, the database, the filesystem and the Deluge client stay at the edges and hand typed values to the core. The core is the `core` internal library (`core/`, `Sparrow.Core.*`), and its `build-depends` never gain an IO library. The shell is the main library (`shell/`, `Sparrow.Shell.*`). The single `sparrow` executable (`app/`) only calls the shell's CLI, and the web UI is its `web-ui` subcommand.
- **Shell dependencies use the handle pattern, for now.** Each external dependency (Deluge, the database, the feeds, the clock) is a record of `IO` functions, passed explicitly as an argument to the shell code that needs it. Code runs in plain `IO`. Errors are exceptions for infrastructure failures and `Either` where a caller acts on a specific failure. This is a deliberate first stage: once passing handles around becomes painful, the shell moves to the `ReaderT Env IO` pattern, with the same handle records in `Env`. Point the pain out when it shows up, but don't start that refactor without the author's go-ahead.
- **Acronyms stay uppercase** in module, type and constructor names (`Sparrow.Shell.CLI`, `WebUI`, `ToJSON`), as in base, aeson and servant. At the start of a function or variable name the whole acronym is lowercase (`cliOptions`).
- **Make illegal states unrepresentable.** Parse config, feed entries and user input into precise types at the boundary. Code past the boundary trusts those types.
- **cabal owns the package, devenv owns the environment.** Builds, Hackage dependencies and test suites live in the cabal files, which never assume devenv. devenv provides the toolchain, system libraries and services (Deluge), and adds tasks only for workflows that combine them, such as integration tests through `devenv test`. Plain cabal commands are never wrapped in devenv scripts.
- **Test with the standard tooling.** Pure core logic gets unit and property tests; the shell gets integration tests against the devenv services.

## Commits

- Commit directly on `main`; this repo doesn't use branches.
