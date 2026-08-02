#!/bin/bash

# Open Wofi and read the chosen line
CHOICE=$(cat ~/.config/snippets.txt | wofi --show dmenu -i -p "Insert Snippet:" --width 800)

# If you picked something (didn't just hit escape)
if [ -n "$CHOICE" ]; then
    # Extract just the text after the ' :: '
    TEXT=$(echo "$CHOICE" | awk -F ' :: ' '{print $2}')
    
    # Give Wofi 0.2 seconds to close so it doesn't swallow the keystrokes
    sleep 0.2
    
    # Inject the text natively
    wtype "$TEXT"
fi
