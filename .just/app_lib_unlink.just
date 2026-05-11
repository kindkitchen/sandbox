_:

[doc("""
  Remove library symbolic link from an app member.
""")]
[script('bash')]
app_lib_unlink app lib alias="":
    cd {{ ROOT }}
    alias={{ if alias == "" { lib } else { alias } }}
    rm {{ app }}/src/$alias
