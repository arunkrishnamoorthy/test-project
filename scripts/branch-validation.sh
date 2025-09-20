#!/bin/bash
# .git/hooks/pre-push - Simple branch naming validation

# Get current branch name
current_branch=$(git rev-parse --abbrev-ref HEAD)

echo "🔍 Validating branch name: $current_branch"

# Skip main branches
if [[ "$current_branch" == "main" ]] || [[ "$current_branch" == "develop" ]] || [[ "$current_branch" == "staging" ]]; then
    echo "✅ Main branch detected, skipping validation"
    exit 0
fi

# Check if branch follows naming convention
if [[ "$current_branch" =~ ^feature\/.+ ]] || \
   [[ "$current_branch" =~ ^release\/.+ ]] || \
   [[ "$current_branch" =~ ^hotfix\/.+ ]] || \
   [[ "$current_branch" =~ ^bugfix\/.+ ]]; then
    echo "✅ Branch name '$current_branch' follows naming conventions"
    exit 0
else
    echo "❌ Branch name '$current_branch' violates naming conventions"
    echo ""
    echo "📋 Allowed patterns:"
    echo "• feature/* - New feature development"
    echo "• release/* - Release preparation and final testing" 
    echo "• hotfix/* - Critical production fixes"
    echo "• bugfix/* - Non-critical bug fixes"
    echo ""
    echo "✅ Valid examples:"
    echo "• feature/user-authentication"
    echo "• bugfix/login-validation"
    echo "• hotfix/security-patch"
    echo "• release/v1.2.0"
    echo ""
    echo "🔧 To fix:"
    echo "1. Rename your branch: git branch -m $current_branch <new-name>"
    echo "2. Try pushing again"
    echo ""
    echo "🚫 Push blocked due to invalid branch name"
    exit 1
fi