#!/bin/bash
# context-switcher.sh  (Strategy 1: Write – dynamic context injection)
#
# Runs on every prompt via the UserPromptSubmit hook in .claude/settings.json.
# Whatever this script prints to stdout is added to Claude's context for that prompt.
# It selects ONLY the context files relevant to the current git branch and prompt,
# so the always-loaded CLAUDE.md can stay small.
#
# Safe against duplicates: each file is printed at most once per prompt, and nothing
# is ever appended to CLAUDE.md, so the context window cannot bloat over time.

PROJECT_DIR="${CLAUDE_PROJECT_DIR:-$(pwd)}"
CONTEXT_DIR="$PROJECT_DIR/.claude/context"
BRANCH=$(git -C "$PROJECT_DIR" branch --show-current 2>/dev/null)
INPUT=$(cat)   # hook payload (JSON that contains the user's prompt)

LOADED=""
add_context() {
    local file="$CONTEXT_DIR/$1"
    # skip if already loaded this prompt or missing
    if [[ " $LOADED " == *" $1 "* ]] || [[ ! -f "$file" ]]; then
        return
    fi
    LOADED="$LOADED $1"
    echo "----- context: $1 -----"
    cat "$file"
    echo
}

# --- Branch-based context ---
case "$BRANCH" in
    env/*|environment/*)   add_context "environment.md" ;;
    qlearning/*|agent/*)   add_context "q-learning.md" ;;
    experiment*/*)         add_context "experiments.md"; add_context "q-learning.md" ;;
esac

# --- Query-based context (case-insensitive keyword match on the prompt) ---
if echo "$INPUT" | grep -Eiq 'q-?learn|q-?table|q-?value|alpha|epsilon|explor|temporal|td |learning rate'; then
    add_context "q-learning.md"
fi
if echo "$INPUT" | grep -Eiq 'experiment|living cost|episode|log|plot|curve|success rate|seed'; then
    add_context "experiments.md"
fi

exit 0
