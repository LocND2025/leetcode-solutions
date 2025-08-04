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

# Determine difficulty
if [ $PROBLEM_NUM -le 600 ]; then
    DIFFICULTY="easy"
elif [ $PROBLEM_NUM -le 1200 ]; then
    DIFFICULTY="medium"
else
    DIFFICULTY="hard"
fi

# Pad problem number with zeros to 3 digits
PADDED_NUM=$(printf "%03d" $PROBLEM_NUM)

echo "🚀 Running problem $PROBLEM_NUM: $PROBLEM_NAME in $LANGUAGE..."

case $LANGUAGE in
    "typescript")
        cd "typescript/$DIFFICULTY/${PADDED_NUM}-${PROBLEM_NAME_FORMATTED}" && npx ts-node solution.ts
        ;;
    "python")
        cd "python/$DIFFICULTY/${PADDED_NUM}_${PROBLEM_NAME_FORMATTED}" && python3 solution.py
        ;;
    "java")
        cd "java/src/main/java/com/leetcode/$DIFFICULTY/$(printf "%03d" $PROBLEM_NUM)_problem" && javac *.java && java Solution
        ;;
    "rust")
        cd rust && cargo run --bin "$(printf "%03d" $PROBLEM_NUM)"
        ;;
    "go")
        cd "go/$DIFFICULTY/$(printf "%03d" $PROBLEM_NUM)_problem" && go run .
        ;;
    *)
        echo "Language $LANGUAGE not supported"
        exit 1
        ;;
esac