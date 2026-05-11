# Log Utilities

Log utilities for custom just tasks.

## Overview

Provides formatted message printing with different severity levels for
consistent task output formatting.

## Recipes

### `print`

Print a styled message with italic and inverted text formatting.

**Parameters:**

- `message` (default: `""`) - The message text to print

### `printInfo`

Print an info-level message with green background highlighting.

**Parameters:**

- `message` (default: `"INFO"`) - The message text to print

### `printWarning`

Print a warning-level message with yellow background highlighting.

**Parameters:**

- `message` (default: `"WARNING"`) - The message text to print

### `printError`

Print an error-level message with red background highlighting.

**Parameters:**

- `message` (default: `"ERROR"`) - The message text to print

## Usage

```just
just print "Operation complete"
just printInfo "Setup successful"
just printWarning "Check configuration"
just printError "Operation failed"
```
