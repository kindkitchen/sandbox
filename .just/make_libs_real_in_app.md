# make_libs_real_in_app Recipe

## Purpose

Replaces symlinks in the specified app directory with actual copies of their
content.

## How It Works

For each symlink found in the target app directory, the recipe:

1. Resolves the symlink target path
2. Removes the symlink
3. Creates a directory in its place
4. Copies all files from the symlink target into the newly created directory

## Debugging Information

- **The link's path**: The original symlink location that is being replaced
- **Copies are from path**: The target directory whose content is being copied
  to replace the symlink

## Parameters

- `app`: The application directory path to scan for symlinks
