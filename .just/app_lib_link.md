# App Library Linking Mechanism

## Overview

Core mechanism for integrating shared code across project members. Members are
top-level folders in the repository that can share lib-like code while
maintaining their own private app-level code.

## Directory Structure

- **Code Storage**: All code resides in `<src>` folder
- **Shared Code**: Shareable code located in `<src/lib>`
- **App Code**: Private, non-shareable code remains in the member's `<src>`

## How It Works

When executing the `app_lib_link` command, it creates a symbolic link from one
member's shareable `<lib>` folder to another member, using a special alias. This
approach:

- Maintains relative imports across linked libraries
- Allows libraries to have their own dependencies

## Dependency Management

If library A depends on library B, but you only need A in project C:

- Link both A and B to project C
- A's transitive dependencies must be explicitly linked where needed
