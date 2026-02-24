#!/bin/bash
set -e

PROJECT_ROOT="$(cd "$(dirname "$0")/.." && pwd)"

echo "Generating Claude agent files for: $PROJECT_ROOT"

mkdir -p .claude/agents

for template in .claude/templates/agents/*.md; do
  agent=$(basename "$template")
  sed "s|{{PROJECT_ROOT}}|$PROJECT_ROOT|g" "$template" > ".claude/agents/$agent"
  echo "  -> .claude/agents/$agent"
done

echo "Done. Re-run this script if you move the project."
