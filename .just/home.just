[doc("""
Specialized root project (members) task - similar to <just app>
""")]
[script('bash')]
home *args="":
    cd {{ ROOT }}
    OPEN_FOLDER_IN_EDITOR="{{ OPEN_FOLDER_IN_EDITOR }}"
    {{ if args == "cd" { "$OPEN_FOLDER_IN_EDITOR ." } else { args } }}
