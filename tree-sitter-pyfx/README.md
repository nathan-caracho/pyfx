# Tree-sitter PyFX

Tree-sitter grammar for the PyFX programming language.

PyFX is a Python-transpiling language with enhanced syntax features.

## Setup

```bash
# Install dependencies
npm install

# Generate parser
tree-sitter generate

# Run tests
tree-sitter test
```

## Usage

```bash
# Parse a .pyfx file
tree-sitter parse example.pyfx

# Syntax highlight
tree-sitter highlight example.pyfx

# Interactive parsing (debug mode)
tree-sitter parse --debug
```

## Development

This grammar extends tree-sitter-python with PyFX-specific language features.

To add new syntax rules:
1. Edit `grammar.js`
2. Run `tree-sitter generate`
3. Add tests to `test/corpus/`
4. Run `tree-sitter test`

## Grammar Structure

- **Base**: Python syntax compatibility
- **Extensions**: PyFX-specific features
- **Target**: Transpiles to Python

## Files

- `grammar.js` - Grammar definition
- `queries/highlights.scm` - Syntax highlighting rules
- `queries/indents.scm` - Indentation rules
- `test/corpus/` - Test cases

## Integration

Add to your Rust project:
```toml
[dependencies]
tree-sitter = "0.20"
tree-sitter-pyfx = { path = "../tree-sitter-pyfx" }
```
