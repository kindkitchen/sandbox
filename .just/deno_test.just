[doc("""
Run Deno test suites in the current working directory context.
---
Executes tests with environment configuration and optional pattern matching.
All dependencies (-A flag) are allowed during test execution.
---
Usage:
    just test                    # Run all test files
    just test pattern_name       # Run tests matching pattern

Examples:
    just test                    # Runs all *.test.ts files
    just test unit               # Runs tests matching 'unit' pattern
""")]
[script("bash")]
[no-cd]
test pattern="":
    export PATTERN="{{ pattern }}"
    export TEST_TIME_LABEL=$(date +"%b%-d.%H.%M.%S")
    if [ -n "$PATTERN" ]; then
        find . -type f -not -path "./node_modules/*" \( -path "*$PATTERN*" -path "*.test.ts" \) |
        xargs deno test -A --env-file=default.env --env-file=.env
    else
        find . -type f -not -path "./node_modules/*" \( -name "*test.ts" \)
    fi
