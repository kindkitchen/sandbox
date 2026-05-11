_:

[doc("""Print a styled message""")]
@print message="":
    echo "{{ ITALIC + INVERT }} {{ message }} {{ NORMAL }}"

[doc("""Print an info-level message with green highlighting""")]
@printInfo message="INFO":
    echo "{{ NORMAL }}{{ BG_GREEN }}____________{{ NORMAL }}"
    echo "{{ BOLD + INVERT }} {{ message }} "
    echo "{{ NORMAL }}{{ BG_GREEN }}____________{{ NORMAL }}"

[doc("""Print a warning-level message with yellow highlighting""")]
@printWarning message="WARNING":
    echo "{{ NORMAL }}{{ BG_YELLOW }}____________{{ NORMAL }}"
    echo "{{ INVERT }} {{ message }} "
    echo "{{ NORMAL }}{{ BG_YELLOW }}____________{{ NORMAL }}"

[doc("""Print an error-level message with red highlighting""")]
@printError message="ERROR":
    echo "{{ NORMAL }}{{ BG_RED }}____________{{ NORMAL }}"
    echo "{{ INVERT }} {{ message }} "
    echo "{{ NORMAL }}{{ BG_RED }}____________{{ NORMAL }}"
