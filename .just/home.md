# home Task

Specialized root project (members) task - similar to `<just app>` but configured
for the project root.

## Usage

Opens or executes commands in the root directory of the project, with support
for editor integration.

## Arguments

- `*args` - Optional command arguments (default: empty string)
  - `cd` - Opens the root folder in the configured editor
  - Other values - Executed as commands in the project root

## Environment

- `ROOT` - Project root directory
- `OPEN_FOLDER_IN_EDITOR` - Editor command for folder integration
