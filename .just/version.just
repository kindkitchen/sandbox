_:

[doc("""
  Extracts the project version from VERSION.md, removing markdown formatting.
""")]
[script('bash')]
version:
    cd {{ ROOT }}
    head -n 1 ./VERSION.md | awk '{
        sub(/#*\s*v?/, "");
        sub(/\s+.*/, "");
        print
      }'
