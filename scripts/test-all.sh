#!/bin/bash

if [ $# -ne 1 ]; then
    echo "Usage: $0 <language>"
    echo "Languages: typescript, python, java, rust, go"
    exit 1
fi

LANGUAGE=$1

echo "🧪 Running all tests for $LANGUAGE..."

case $LANGUAGE in
    "typescript")
        cd typescript && npm test
        ;;
    "python")
        cd python && python3 -m pytest . -v
        ;;
    "java")
        cd java && mvn test
        ;;
    "rust")
        cd rust && cargo test
        ;;
    "go")
        cd go && go test ./...
        ;;
    *)
        echo "Language $LANGUAGE not supported"
        exit 1
        ;;
esac