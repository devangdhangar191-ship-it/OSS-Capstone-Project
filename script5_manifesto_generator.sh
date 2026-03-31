#!/bin/bash
# ============================================================
# Script 5: Open Source Manifesto Generator
# Author: Devang Dhangar | Roll: 24BCE10713
# Course: Open Source Software | Chosen Software: Git
# Description: Asks the user three interactive questions and
#              generates a personalised open-source philosophy
#              statement, saving it to a .txt file.
# ============================================================

# --- Alias demonstration ---
# In a real shell session you could define: alias today='date +%d-%B-%Y'
# Here we show the concept with a comment and use the full command below
# alias today='date +%d-%B-%Y'   # (aliases don't persist in scripts, shown for concept)

echo "================================================================"
echo "         OPEN SOURCE MANIFESTO GENERATOR"
echo "================================================================"
echo ""
echo "  Answer three questions to generate your personal"
echo "  open-source philosophy statement."
echo ""
echo "----------------------------------------------------------------"

# --- Interactive input using read -p ---
# read -p displays a prompt and stores the answer in a variable

read -p "  1. Name one open-source tool you use every day: " TOOL
echo ""

read -p "  2. In one word, what does 'freedom' mean to you? " FREEDOM
echo ""

read -p "  3. Name one thing you would build and share freely: " BUILD
echo ""

# --- Get current date for the manifesto header ---
DATE=$(date '+%d %B %Y')

# --- Define the output filename using the current username ---
# This makes the file unique per user
OUTPUT="manifesto_$(whoami).txt"

echo "----------------------------------------------------------------"
echo "  Generating your manifesto..."
echo "----------------------------------------------------------------"
echo ""

# --- Compose the manifesto using string concatenation ---
# We write multiple echo lines to the file using >> (append)
# The first write uses > to create/overwrite the file cleanly

# Write header
echo "================================================================" > "$OUTPUT"
echo "  OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Generated on: $DATE" >> "$OUTPUT"
echo "  Author: $(whoami)" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write the personalised philosophy paragraph using the user's answers
echo "  Every day, I rely on $TOOL — a tool built not by a corporation" >> "$OUTPUT"
echo "  for profit, but by people who believed that software should be" >> "$OUTPUT"
echo "  shared. To me, freedom means $FREEDOM. That single idea is the" >> "$OUTPUT"
echo "  foundation of the open-source movement: that knowledge grows" >> "$OUTPUT"
echo "  when it is given away, not hoarded." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  I believe in the power of open collaboration. One day, I want" >> "$OUTPUT"
echo "  to build $BUILD and release it freely for anyone to use," >> "$OUTPUT"
echo "  modify, and improve. Standing on the shoulders of those who" >> "$OUTPUT"
echo "  shared their work before me, I commit to giving back — because" >> "$OUTPUT"
echo "  the open-source ecosystem only thrives when contributors" >> "$OUTPUT"
echo "  outnumber consumers." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  This is my commitment to the open-source community." >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Write Git-specific note
echo "----------------------------------------------------------------" >> "$OUTPUT"
echo "  WHY GIT MATTERS TO THIS MANIFESTO" >> "$OUTPUT"
echo "----------------------------------------------------------------" >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "  Git exists because Linus Torvalds refused to accept that a" >> "$OUTPUT"
echo "  proprietary company could hold the kernel's version history" >> "$OUTPUT"
echo "  hostage. He built a better tool in two weeks and gave it away." >> "$OUTPUT"
echo "  That act of defiant generosity now underpins every software" >> "$OUTPUT"
echo "  project on earth. My manifesto stands on that legacy." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "================================================================" >> "$OUTPUT"

# --- Confirm the file was created and display it ---
echo "  [OK] Manifesto saved to: $OUTPUT"
echo ""
echo "================================================================"
echo "  YOUR MANIFESTO:"
echo "================================================================"
echo ""

# Display the saved manifesto back to the user
cat "$OUTPUT"
