# CHANGELOG

## v0.2.2 (2026-12-29)

- Source the nearest detected `.env` file instead of another `.env` file found in `PATH`
- Keep internal variables out of the command's environment and preserve existing `CURRENT_DIR`, `ENVFILES`, and `envfile` values
- Return to the original directory before sourcing `.env`, so a `CURRENT_DIR` value in that file no longer changes where the command runs

## v0.2.1 (2022-10-12)

- Save the current directory before moving to parent directories so we can return to it once done traversing up parent paths

## v0.2.0 (2022-10-12)

- Recursively search up through parent directories for `.env` files when a local copy cannot be found

## v0.1.0 (2022-07-26)

- Initial release
- Source `.env` files at the root of where you run your commands from (eg: Running `clienv make test` will source the `.env` file in the root of the project you ran the command from)
