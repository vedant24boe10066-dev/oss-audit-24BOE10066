#!/bin/bash
# =============================================================
# Script 5: Open Source Manifesto Generator
# Author: Vedant Patidar | Reg No: 24BOE10066
# Course: Open Source Software | Capstone Project
# Generates a personalised open source philosophy statement
# =============================================================

# --- Alias concept demonstration ---
# In a real shell session you might run: alias ll='ls -la'
# Aliases create shorthand for longer commands — a small but
# powerful example of the open source spirit: make tools work
# the way YOU want them to. Here we demonstrate the concept:
# alias show_manifesto='cat manifesto_$(whoami).txt'

echo "============================================================"
echo "       OPEN SOURCE MANIFESTO GENERATOR"
echo "============================================================"
echo ""
echo "Answer three questions to generate your personal open"
echo "source philosophy statement."
echo ""

# --- Collect user input interactively using read ---
read -p "1. Name one open-source tool you use every day: " TOOL
echo ""
read -p "2. In one word, what does 'freedom' mean to you in software? " FREEDOM
echo ""
read -p "3. Name one thing you would build and share freely with the world: " BUILD
echo ""

# --- Get current date and set output filename ---
DATE=$(date '+%d %B %Y')
AUTHOR=$(whoami)
OUTPUT="manifesto_${AUTHOR}.txt"

# --- Compose the manifesto paragraph using string concatenation ---
# Build each line separately, then write to file with >>

# Clear any existing manifesto file first
> "$OUTPUT"

# Write the manifesto to file line by line
echo "============================================================" >> "$OUTPUT"
echo "  MY OPEN SOURCE MANIFESTO" >> "$OUTPUT"
echo "  Written by: $AUTHOR | Date: $DATE" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"
echo "" >> "$OUTPUT"

# Compose the main paragraph using the user's three answers
echo "Every day, I rely on $TOOL — a piece of software that someone" >> "$OUTPUT"
echo "built, shared, and gave to the world without asking for anything" >> "$OUTPUT"
echo "in return. To me, freedom in software means $FREEDOM: the right" >> "$OUTPUT"
echo "to understand the tools I use, to fix them when they break, and" >> "$OUTPUT"
echo "to share those fixes with others." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "One day, I want to build $BUILD and release it as open source." >> "$OUTPUT"
echo "Not because I have to, but because I understand now that software" >> "$OUTPUT"
echo "is not just code — it is knowledge. And knowledge grows when it" >> "$OUTPUT"
echo "is shared. Standing on the work of thousands of contributors who" >> "$OUTPUT"
echo "came before me, I choose to add my work to that foundation rather" >> "$OUTPUT"
echo "than lock it away." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "This is what open source means to me." >> "$OUTPUT"
echo "" >> "$OUTPUT"
echo "============================================================" >> "$OUTPUT"

# --- Confirm save and display the manifesto ---
echo "------------------------------------------------------------"
echo "  Manifesto saved to: $OUTPUT"
echo "  (Run 'cat $OUTPUT' at any time to read it again)"
echo ""
echo "  Alias tip: you could set  alias mymanifesto='cat $OUTPUT'"
echo "  to read it with a single command — that is the open source"
echo "  spirit: shape your tools to fit your workflow."
echo "------------------------------------------------------------"
echo ""

# Display the manifesto content
cat "$OUTPUT"
echo "============================================================"
