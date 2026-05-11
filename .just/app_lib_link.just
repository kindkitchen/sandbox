_:

[doc("""
  Links shared library code between project members.
  Shares lib-like code from one member to another with optional alias,
  preserving relative imports and managing transitive dependencies.
""")]
[script('bash')]
app_lib_link app lib alias="":
    cd {{ ROOT }}
    alias={{ if alias == "" { lib } else { alias } }}
    ln -sr {{ lib }}/src/lib {{ app }}/src/$alias
