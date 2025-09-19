#!/bin/bash
echo ":bulb: HINT SYSTEM"
echo "==============="
# Count how many clues have been found
CLUES_FOUND=$(find apartment -name ".clues" -exec ls {} \; 2>/dev/null | wc -l)
if [ $CLUES_FOUND -eq 0 ]; then
    echo ":thought_bubble: Start by exploring each room thoroughly."
    echo ":thought_bubble: Don’t forget to check hidden files with 'ls -la'"
elif [ $CLUES_FOUND -le 2 ]; then
    echo ":thought_bubble: You’re making progress! Keep looking for memory fragments."
    echo ":thought_bubble: Try examining everything in each room."
else
    echo ":thought_bubble: You’ve found some clues! Think about your morning routine."
    echo ":thought_bubble: Where do you usually multitask with your phone?"
fi
