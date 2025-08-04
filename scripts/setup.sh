#!/bin/bash

echo "🚀 Setting up LeetCode Solutions workspace..."

# TypeScript setup
echo "📦 Setting up TypeScript..."
cd typescript && npm install && cd ..

# Python setup
echo "🐍 Setting up Python..."
cd python && pip3 install -r requirements.txt && cd ..

# Java setup
echo "☕ Setting up Java..."
cd java && mvn clean compile && cd ..

# Go setup  
echo "🐹 Setting up Go..."
cd go && go mod tidy && cd ..

# Rust setup
echo "🦀 Setting up Rust..."
cd rust && cargo build && cd ..

echo "✅ Setup complete! All languages ready for LeetCode solutions."
echo ""
echo "📖 Usage:"
echo "  ./scripts/new-problem.sh <number> <language>  # Create new problem"
echo "  ./scripts/test.sh <number> <language>         # Test specific problem"
echo "  ./scripts/test-all.sh <language>              # Test all problems in language"