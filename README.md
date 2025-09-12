# PyFX

A Python-transpiling programming language with enhanced syntax features.

## Overview

PyFX is a modern programming language that transpiles to Python, providing additional syntax features and improvements while maintaining full Python compatibility. The language aims to enhance developer productivity by offering cleaner syntax and advanced language constructs that compile down to efficient Python code.

## Project Structure

```
pyfx/
├── bind/                    # Python bindings and runtime
│   ├── main.py             # Main entry point
│   ├── pyproject.toml      # Python project configuration
│   └── .python-version     # Python version specification
├── compiler/               # Rust-based compiler
│   ├── src/lib.rs          # Compiler core library
│   └── Cargo.toml          # Rust project configuration
├── tree-sitter-pyfx/       # Language grammar definition
│   ├── grammar.js          # Tree-sitter grammar rules
│   ├── queries/            # Syntax highlighting queries
│   ├── test/               # Grammar test corpus
│   └── examples/           # Example PyFX files
├── docs/                   # Documentation
│   ├── index.md            # Documentation homepage
│   ├── requirements.txt    # MkDocs dependencies
│   └── mkdocs.yml          # Documentation configuration
├── scripts/                # Development scripts
│   └── tree-sitter.sh      # Grammar setup automation
├── dockerfile              # Container for documentation
└── justfile               # Task runner configuration
```

## Components

### 🔧 Compiler (`compiler/`)
- **Language**: Rust
- **Purpose**: Core PyFX language compiler
- **Features**: Transpiles PyFX source code to Python

### 🐍 Python Bindings (`bind/`)
- **Language**: Python 3.10+
- **Purpose**: Runtime support and Python integration
- **Features**: Provides seamless integration with Python ecosystem

### 📝 Grammar (`tree-sitter-pyfx/`)
- **Technology**: Tree-sitter
- **Purpose**: Language syntax definition and parsing
- **Features**: 
  - Syntax highlighting support
  - IDE integration capabilities
  - Comprehensive test coverage
  - Based on tree-sitter-python with PyFX extensions

### 📚 Documentation (`docs/`)
- **Technology**: MkDocs with Material theme
- **Purpose**: Project documentation and guides
- **Features**: 
  - Comprehensive language reference
  - Getting started guides
  - API documentation

## Quick Start

### Prerequisites

- **Rust** (latest stable version)
- **Python** 3.10 or higher
- **Node.js** (for tree-sitter)
- **Tree-sitter CLI**

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/nathan-caracho/pyfx.git
cd pyfx
```

2. **Set up the grammar**
```bash
just create-grammar
# or manually:
./scripts/tree-sitter.sh
```

3. **Build the compiler**
```bash
cd compiler
cargo build --release
```

4. **Install Python bindings**
```bash
cd bind
pip install -e .
```

### Development Setup

1. **Grammar development**
```bash
cd tree-sitter-pyfx
./dev.sh setup      # Install dependencies
./dev.sh generate   # Generate parser
./dev.sh test       # Run tests
```

2. **Documentation**
```bash
cd docs
pip install -r requirements.txt
mkdocs serve        # Local development server
# or using Docker:
docker build -t pyfx-docs .
docker run -p 8080:8080 pyfx-docs
```

## Language Features

PyFX extends Python with enhanced syntax while maintaining full backward compatibility:

- ✅ **Python Compatibility**: All valid Python code is valid PyFX code
- 🚀 **Enhanced Syntax**: Additional language constructs for improved expressiveness
- 🔄 **Transpilation**: Compiles to clean, readable Python code
- 🎯 **Type Safety**: Optional enhanced type checking
- 📦 **Ecosystem Integration**: Full compatibility with Python packages and tooling

## Development Workflow

### Adding New Language Features

1. **Define Grammar**: Update `tree-sitter-pyfx/grammar.js`
2. **Add Tests**: Create test cases in `tree-sitter-pyfx/test/corpus/`
3. **Implement Compiler**: Add compilation logic in `compiler/src/`
4. **Update Bindings**: Modify Python bindings if needed
5. **Document**: Update documentation in `docs/`

### Testing

```bash
# Test grammar
cd tree-sitter-pyfx
./dev.sh test

# Test compiler
cd compiler
cargo test

# Test bindings
cd bind
python -m pytest
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Make your changes following the project structure
4. Add tests for new functionality
5. Update documentation as needed
6. Commit your changes (`git commit -m 'Add amazing feature'`)
7. Push to the branch (`git push origin feature/amazing-feature`)
8. Open a Pull Request

### Commit Guidelines

Follow the established patterns:
- `feat:` New features
- `fix:` Bug fixes
- `docs:` Documentation updates
- `test:` Test additions/modifications
- `refactor:` Code refactoring
- `chore:` Maintenance tasks

## Tools and Scripts

- **`justfile`**: Task automation (run `just --list` for available commands)
- **`scripts/tree-sitter.sh`**: Automated grammar setup from tree-sitter-python
- **`tree-sitter-pyfx/dev.sh`**: Grammar development helper
- **`dockerfile`**: Documentation container

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Roadmap

- [ ] Core language features implementation
- [ ] IDE plugins and tooling
- [ ] Package manager integration
- [ ] Performance optimizations
- [ ] Community ecosystem development

## Support

- 📖 **Documentation**: Check the `docs/` directory
- 🐛 **Issues**: Report bugs via GitHub Issues
- 💬 **Discussions**: Join GitHub Discussions for questions
- 📧 **Contact**: Reach out via GitHub

---

**PyFX** - Enhancing Python with modern language design 🚀
