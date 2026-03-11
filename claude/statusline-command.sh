#!/bin/bash
input=$(cat)

# Helper functions to extract data from JSON input
get_model_name() { echo "$input" | jq -r '.model.display_name'; }
get_cost() { echo "$input" | jq -r '.cost.total_cost_usd'; }
get_lines_added() { echo "$input" | jq -r '.cost.total_lines_added'; }
get_lines_removed() { echo "$input" | jq -r '.cost.total_lines_removed'; }
get_duration() { echo "$input" | jq -r '.cost.total_duration_ms'; }
get_session_id() { echo "$input" | jq -r '.session_id'; }
get_transcript_path() { echo "$input" | jq -r '.transcript_path'; }
get_current_dir() { echo "$input" | jq -r '.workspace.current_dir'; }

# Ocean creatures easter egg 🌊
# Living ocean creatures and natural ocean elements only!
OCEAN_CREATURES=(
    "🐋" "🐬" "🐙" "🦈" "🐠" "🐡" "🦑" "🐟" "🦞" "🦀"
    "🐚" "🦐" "🪼" "🐢" "🦭" "🦦" "🐳" "🦪" "🐊" "🐧"
    "⭐" "🌊" "🪸"
)
RANDOM_INDEX=$((RANDOM % ${#OCEAN_CREATURES[@]}))
OCEAN_CREATURE="${OCEAN_CREATURES[$RANDOM_INDEX]}"

# Extract values
MODEL=$(get_model_name)
COST=$(get_cost)
ADDED=$(get_lines_added)
REMOVED=$(get_lines_removed)
DURATION=$(get_duration)
SESSION_ID=$(get_session_id)
TRANSCRIPT_PATH=$(get_transcript_path)
CURRENT_DIR=$(get_current_dir)

# Format directory to show only the folder name
DIR_NAME=$(basename "$CURRENT_DIR")

# Get git branch information
GIT_BRANCH=""
if [ -n "$CURRENT_DIR" ] && [ -d "$CURRENT_DIR" ]; then
    # Use git to get the current branch, skipping optional locks
    BRANCH=$(cd "$CURRENT_DIR" && git --no-optional-locks rev-parse --abbrev-ref HEAD 2>/dev/null)
    if [ -n "$BRANCH" ]; then
        GIT_BRANCH="🌵 ${BRANCH}"
    fi
fi

# Format duration to be more readable
# Convert ms to total minutes
DURATION_TOTAL_MIN=$(echo "$DURATION / 60000" | bc 2>/dev/null || echo "0")

# Format based on duration
if [ "$DURATION_TOTAL_MIN" -ge 60 ]; then
    # 1 hour or more: show "2h 30m" format
    HOURS=$((DURATION_TOTAL_MIN / 60))
    MINUTES=$((DURATION_TOTAL_MIN % 60))
    DURATION_FORMATTED="${HOURS}h ${MINUTES}m"
else
    # Under 1 hour: show "45m" format
    DURATION_FORMATTED="${DURATION_TOTAL_MIN}m"
fi

# Output the status line (first line of stdout becomes the status bar)
RESET="\033[0m"
BLUE="\033[1;34m"
GREEN_TEXT="\033[1;32m"

# Build the status line with conditional git branch display
if [ -n "$GIT_BRANCH" ]; then
    echo -e "${OCEAN_CREATURE} [$MODEL] | ${BLUE}📁 ${DIR_NAME}${RESET} | ${GREEN_TEXT}${GIT_BRANCH}${RESET} | ⏱️ ${DURATION_FORMATTED}"
else
    echo -e "${OCEAN_CREATURE} [$MODEL] | ${BLUE}📁 ${DIR_NAME}${RESET} | ⏱️ ${DURATION_FORMATTED}"
fi
