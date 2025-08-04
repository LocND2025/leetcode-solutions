# LeetCode Solutions

Multi-language LeetCode solutions repository supporting TypeScript, Python, Java, Rust, and Go.

## 🏗️ Structure

```
leetcode-solutions/
├── typescript/          # TypeScript solutions
├── python/             # Python solutions  
├── java/               # Java solutions
├── rust/               # Rust solutions
├── go/                 # Go solutions
├── scripts/            # Utility scripts
└── README.md
```

## 🚀 Quick Start

### Prerequisites
- Node.js 18+ (for TypeScript)
- Python 3.8+ (for Python)
- Java 11+ & Maven (for Java)
- Rust & Cargo (for Rust)
- Go 1.19+ (for Go)

### Setup
```bash
# Install all dependencies
./scripts/setup.sh

# Create a new problem solution
./scripts/new-problem.sh <problem-number> <language>

# Run tests for a specific problem
./scripts/test.sh <problem-number> <language>

# Run all tests for a language
./scripts/test-all.sh <language>
```

## 📁 Problem Organization

Each problem follows this structure:
```
<language>/
├── easy/
│   └── 001-two-sum/
│       ├── solution.ts (or .py, .java, .rs, .go)
│       ├── solution.test.ts
│       └── README.md
├── medium/
└── hard/
```

## 🧪 Testing

Each language uses its respective testing framework:
- **TypeScript**: Jest
- **Python**: pytest
- **Java**: JUnit 5
- **Rust**: Built-in test framework
- **Go**: Built-in test framework

## 📝 Contributing

1. Use the provided scripts to create new problems
2. Follow the established naming conventions
3. Include comprehensive test cases
4. Add problem description and complexity analysis

## 🎯 Current Progress

- ✅ TypeScript setup
- 🔄 Learning Python, Java, Rust, Go