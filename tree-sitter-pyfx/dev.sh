#!/bin/bash
# Development helper script for tree-sitter-pyfx

case "$1" in
    "setup")
        echo "📦 Installing dependencies..."
        npm install
        ;;
    "gen"|"generate")
        echo "🔧 Generating parser..."
        tree-sitter generate
        ;;
    "test")
        echo "🧪 Running tests..."
        tree-sitter test
        ;;
    "parse")
        if [ -z "$2" ]; then
            echo "Usage: ./dev.sh parse <file.pyfx>"
            exit 1
        fi
        echo "🔍 Parsing $2..."
        tree-sitter parse "$2"
        ;;
    "highlight")
        if [ -z "$2" ]; then
            echo "Usage: ./dev.sh highlight <file.pyfx>"
            exit 1
        fi
        echo "🎨 Highlighting $2..."
        tree-sitter highlight "$2"
        ;;
    "debug")
        if [ -z "$2" ]; then
            echo "Usage: ./dev.sh debug <file.pyfx>"
            exit 1
        fi
        echo "🐛 Debug parsing $2..."
        tree-sitter parse "$2" --debug
        ;;
    *)
        echo "PyFX Grammar Development Helper"
        echo ""
        echo "Usage: ./dev.sh <command> [args]"
        echo ""
        echo "Commands:"
        echo "  setup           Install dependencies"
        echo "  gen|generate    Generate parser"
        echo "  test            Run test corpus"
        echo "  parse <file>    Parse a PyFX file"
        echo "  highlight <file> Show syntax highlighting"
        echo "  debug <file>    Debug parse with trace"
        ;;
esac
