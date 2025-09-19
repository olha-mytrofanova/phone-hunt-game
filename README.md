# :mobile_phone: Phone Hunt - CLI Adventure Game

You’ve lost your phone somewhere in your apartment! Navigate through rooms using cd commands and search for clues.

## How to Play

### Basic Commands:
- cd apartment/[room] - Enter a room
- ls -la - Look around the room
- cat [file] - Examine objects/clues
- find . -name "*phone*" - Search for your phone
- grep -r "ring" . - Listen for phone sounds
- git log --oneline - Check your search history

### Rooms Available:
- bedroom/
- living_room/
- kitchen/
- bathroom/
- hallway/

### Game Rules:
1. Your phone is hidden in one of the rooms
2. Some objects contain clues
3. Use git commits to track your progress
4. Find all clues to locate your phone!

## Getting Started:
bash
cd apartment
ls -la
cat WELCOME.txt

Good luck detective! :magnifying_glass:
