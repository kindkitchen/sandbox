_:

[doc("""Commit all changes with auto-formatted message using relative path.""")]
[script('bash')]
[no-cd]
commit *message="...":
    set -e # exit on first error

    first_word=$(echo "{{ message }}" | awk '{print $1}')

    if [[ $first_word != *: ]]; then
        message="feat: {{ message }}"
    else
        message="{{ message }}"
    fi
    ROOT="{{ ROOT }}"
    REL_PATH="${PWD#$ROOT}"  # segment not matched with ROOT

    # Handle root directory commits - submodules must be committed first
    if [[ "$PWD" == "$ROOT" ]]; then
            # Commit dirty submodules first
        git submodule foreach --quiet '
            if ! git diff --quiet || ! git diff --cached --quiet; then
                echo "Committing submodule $name"
                git add -A
                git commit -m "'"${message}"' [submodule:$name]"
                git push
            fi
        '
    fi

    git add -A
    git commit -m "${message} [${REL_PATH}/]"
