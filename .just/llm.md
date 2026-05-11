# LLM Task Documentation

## llm

**Purpose:** Recursively aggregate all *.md files content into single llm.txt

Collects all markdown files from the project and combines them into a single
llm.txt file for integration with LLM tools and copilot. This serves as a
convenient way to feed the entire project documentation context to language
models.

### Command

```bash
just llm
```

---

## copilot

**Purpose:** Generate copilot-specific instructions (extends `just llm`)

Generates the same llm.txt aggregation but places it in
`.github/copilot-instructions.md` so it will be automatically attached to each
copilot prompt for context. This enables GitHub Copilot to have project-wide
documentation context available during code completion and suggestion
generation.

### Command

```bash
just copilot
```

### Notes

- Requires `.github` directory to exist in the project root
- Automatically places the aggregated markdown at
  `.github/copilot-instructions.md`
- Extends the base `llm` task functionality
