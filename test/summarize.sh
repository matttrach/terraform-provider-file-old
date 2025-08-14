#!/bin/sh
# Copyright (c) HashiCorp, Inc.

# summarize.sh - reads report.json and prints a summary

# Ensure jq is installed
if ! command -v jq > /dev/null; then
    echo "Error: 'jq' is not installed. Please install it to generate the summary."
    exit 1
fi

echo "\n\n==================== TEST SUMMARY ===================="

echo "\nPASSED TESTS:"
jq -r 'select(.Test and .Action == "pass") | "  ✓ " + .Test' report.json

echo "\nFAILED TESTS:"
jq -r 'select(.Test and .Action == "fail") | "  ✗ " + .Test' report.json

echo "\n======================================================"

rm -rf report.json
