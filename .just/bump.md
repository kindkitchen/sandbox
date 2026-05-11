# Bump Recipe Documentation

## Purpose

Read version from VERSION.md and populate across all json files, path to which
should be declared in constant `JSON_FILES_WITH_VERSION`

## Overview

The `bump` recipe automates version management by:

- Reading the semantic version from VERSION.md
- Validating the version format
- Updating version fields across specified JSON configuration files
- Requiring user confirmation before applying changes
