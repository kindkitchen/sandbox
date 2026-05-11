# Deno Test Runner Recipe

## Overview

A shorthand recipe for executing Deno test suites in the current working
directory context.

## Purpose

Provides a convenient wrapper around `deno test` with built-in environment
configuration and optional pattern-based test filtering. Enables comprehensive
test execution with all required permissions.

## Usage

### Run all tests

```bash
just test
```

### Run tests matching a pattern

```bash
just test pattern_name
```

## Examples

- `just test` - Executes all `*.test.ts` files in the project
- `just test unit` - Runs only tests matching the 'unit' pattern

## Features

- Environment file support (default.env and .env)
- Full permission access during test execution (-A flag)
- Optional pattern matching for selective test runs
- Automatic test timestamp labeling
- Excludes node_modules from test discovery
