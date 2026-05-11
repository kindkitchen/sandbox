# Version Management

Extracts the project version from VERSION.md, removing markdown formatting.

The version recipe reads the first line of VERSION.md, strips any markdown
headers (# symbols) and version prefixes (v), then outputs the clean version
string.
