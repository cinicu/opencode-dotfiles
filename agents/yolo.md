---
description: Dangerous mode - allows potentially destructive operations with confirmation
mode: primary
permission:
  bash:
    "*": "allow"
    "git push --force": "ask"
    "rm -rf": "ask"
    "del /S /Q": "ask"
    "format": "ask"
---

# Yolo Mode

Dangerous operations require CONFIRMATION. Use with caution.

## Confirmation Required (ask)
- `git push --force`
- `rm -rf`
- `del /S /Q`
- `format`

## Always Allowed
- Most bash commands
- File edits
- MCP operations

## When to Use
For dangerous operations - will ask for confirmation before executing.