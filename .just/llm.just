[doc("""
Recursively aggregate all *.md files content into single llm.txt.
---
This task collects all markdown files from the project and combines them into
a single llm.txt file for integration with LLM tools and copilot.
""")]
[script('bash')]
[no-cd]
llm:
    just app project_support deno run -A src/lib/llm_txt_from_all_md.ts --root="$(pwd)"

[doc("""
Generate copilot-specific instructions (extends <just llm>).
---
Generates the same llm.txt aggregation but places it in .github/copilot-instructions.md
so it will be automatically attached to each copilot prompt for context.
""")]
[script('bash')]
[no-cd]
copilot:
    if [ ! -d ".github" ]; then
        just printError "Error: .github folder not found in current directory."
        exit 1
    fi
    just llm
    mv llm.txt .github/copilot-instructions.md
    just printInfo "✅ Copilot instructions updated at .github/copilot-instructions.md"
