[doc("""
Replaces symlinks in the specified app directory with actual copies of their content.
For each symlink found, creates a directory in its place and copies all files from the symlink target into it.
""")]
[script('bash')]
make_libs_real_in_app app:
    set -e
    cd {{ ROOT }}
    pwd
    ls
    find "{{ app }}" -type l | while read link; do
        src=$(readlink "$link")
        dir=$(dirname "$link")
        base=$(basename "$link")
        
        cd "$dir"
        rm "$base"
        just printInfo "pwd: $(pwd)"
        just printInfo "command: cp -R \"$src\"/. \"$base\""
        mkdir "$base"
        cp -R "$src"/. "$base"
        
        cd {{ ROOT }}
    done
