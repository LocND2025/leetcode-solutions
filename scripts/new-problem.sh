#!/bin/bash

if [ $# -ne 3 ]; then
    echo "Usage: $0 <problem-number> <language> <problem-name>"
    echo "Example: $0 1 typescript two-sum"
    echo "Languages: typescript, python, java, rust, go"
    exit 1
fi

PROBLEM_NUM=$1
LANGUAGE=$2
PROBLEM_NAME=$3

# Convert problem name to lowercase and replace spaces with hyphens
PROBLEM_NAME_FORMATTED=$(echo "$PROBLEM_NAME" | tr '[:upper:]' '[:lower:]' | tr ' ' '-')

# Determine difficulty based on problem number (rough approximation)
if [ $PROBLEM_NUM -le 600 ]; then
    DIFFICULTY="easy"
elif [ $PROBLEM_NUM -le 1200 ]; then
    DIFFICULTY="medium"
else
    DIFFICULTY="hard"
fi

# Pad problem number with zeros to 3 digits
PADDED_NUM=$(printf "%03d" $PROBLEM_NUM)

echo "Creating problem $PROBLEM_NUM: $PROBLEM_NAME in $LANGUAGE ($DIFFICULTY)..."

case $LANGUAGE in
    "typescript")
        DIR="typescript/$DIFFICULTY/${PADDED_NUM}-${PROBLEM_NAME_FORMATTED}"
        mkdir -p "$DIR"
        cd "$DIR"
        
        # Create solution file
        cat > solution.ts << EOF
/**
 * Problem: $PROBLEM_NAME
 * Difficulty: $DIFFICULTY
 * 
 * Description:
 * [Problem description]
 * 
 * Time Complexity: O(?)
 * Space Complexity: O(?)
 */

export function solution(): any {
    // TODO: Implement solution
    return null;
}
EOF

        # Create test file
        cat > solution.test.ts << EOF
import { solution } from './solution';

describe('$PROBLEM_NAME Solution', () => {
    test('Test case 1', () => {
        // TODO: Add test cases
        expect(solution()).toBe(null);
    });
});
EOF

        # Create README
        cat > README.md << EOF
# $PROBLEM_NAME

## Description

[Problem description]

## Approach

[Solution approach]

## Complexity

- Time: O(?)
- Space: O(?)

## Test Cases

\`\`\`
Input: 
Output: 
\`\`\`
EOF
        ;;
        
    "python")
        DIR="python/$DIFFICULTY/${PADDED_NUM}_${PROBLEM_NAME_FORMATTED}"
        mkdir -p "$DIR"
        cd "$DIR"
        
        # Create solution file
        cat > solution.py << EOF
"""
Problem: $PROBLEM_NAME
Difficulty: $DIFFICULTY

Description:
[Problem description]

Time Complexity: O(?)
Space Complexity: O(?)
"""

def solution():
    """TODO: Implement solution"""
    return None
EOF

        # Create test file
        cat > test_solution.py << EOF
import pytest
from solution import solution

def test_solution():
    """TODO: Add test cases"""
    assert solution() is None
EOF
        ;;
        
    # Add other languages...
    *)
        echo "Language $LANGUAGE not yet implemented"
        exit 1
        ;;
esac

echo "✅ Created problem $PROBLEM_NUM: $PROBLEM_NAME for $LANGUAGE"