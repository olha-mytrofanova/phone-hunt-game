#!/bin/bash
CALLS_FILE=".calls_remaining"
# Initialize calls if file doesn’t exist
if [ ! -f "$CALLS_FILE" ]; then
    echo "3" > "$CALLS_FILE"
fi

CALLS=$(cat "$CALLS_FILE")

if [ "$CALLS" -gt 0 ]; then
    echo ":telephone_receiver: Calling your phone..."
    sleep 1
    echo ":musical_note: *Ring ring*"
    sleep 1
    # Give location hint based on current directory
    CURRENT_DIR=$(basename "$PWD")
    if [ "$CURRENT_DIR" = "kitchen" ]; then
        echo ":loud_sound: You hear it ringing! It’s very close... maybe near your workspace?"
    else
        echo ":loud_sound: You hear a faint ringing sound... it seems to be coming from the kitchen area."
    fi
    # Decrease calls remaining
    echo $(($CALLS - 1)) > "$CALLS_FILE"
    echo "Calls remaining: $(($CALLS - 1))"
else
    echo ":no_mobile_phones: Your phone battery is too low to ring anymore!"
fi
