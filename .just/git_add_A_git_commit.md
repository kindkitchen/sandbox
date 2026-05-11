# Commit Process Steps

1. **Ensure first word ends with colon** - If the first word of the message
   doesn't end with a colon, prepend "feat: " to maintain consistent message
   formatting.

2. **Get relative path from constant ROOT** - Extract the relative path from the
   project root to the current working directory for inclusion in the commit
   message.

3. **Handle root directory commits** - If executing from root, submodules should
   be committed and pushed first to ensure proper dependency ordering.
