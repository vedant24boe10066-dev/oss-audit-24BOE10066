#!/bin/bash
# =============================================================
# Script 2: FOSS Package Inspector
# Author: Vedant Patidar | Reg No: 24BOE10066
# Course: Open Source Software | Capstone Project
# Checks if a FOSS package is installed and describes it
# =============================================================

# --- Package to inspect (set to git for this audit) ---
PACKAGE="git"

echo "============================================================"
echo "          FOSS PACKAGE INSPECTOR"
echo "============================================================"
echo ""

# --- Detect package manager and check installation ---
# Different Linux distros use different package managers
if command -v rpm &>/dev/null; then
    # RPM-based systems (RHEL, Fedora, CentOS)
    if rpm -q "$PACKAGE" &>/dev/null; then
        echo "[FOUND] $PACKAGE is installed on this system (RPM)."
        echo ""
        echo "--- Package Details ---"
        rpm -qi "$PACKAGE" | grep -E "Version|License|Summary|URL"
    else
        echo "[NOT FOUND] $PACKAGE is not installed. Install with:"
        echo "  sudo dnf install $PACKAGE   (Fedora/RHEL)"
    fi

elif command -v dpkg &>/dev/null; then
    # DEB-based systems (Ubuntu, Debian)
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        echo "[FOUND] $PACKAGE is installed on this system (DEB)."
        echo ""
        echo "--- Package Details ---"
        dpkg -l "$PACKAGE" | grep "^ii"
        # Show more info if apt-cache is available
        apt-cache show "$PACKAGE" 2>/dev/null | grep -E "Version|License|Homepage|Description" | head -6
    else
        echo "[NOT FOUND] $PACKAGE is not installed. Install with:"
        echo "  sudo apt install $PACKAGE   (Ubuntu/Debian)"
    fi

else
    # Fallback: check if binary exists in PATH
    if command -v "$PACKAGE" &>/dev/null; then
        echo "[FOUND] $PACKAGE binary is available at: $(which $PACKAGE)"
        git --version
    else
        echo "[NOT FOUND] $PACKAGE is not installed and no known package manager found."
    fi
fi

echo ""
echo "--- Open Source Philosophy Note ---"

# --- Case statement: print philosophy note based on package name ---
case "$PACKAGE" in
    git)
        echo "Git: Born from necessity when Linus Torvalds needed a free,"
        echo "distributed version control system after BitKeeper was no"
        echo "longer available to the Linux kernel team. Git embodies the"
        echo "open source principle: when proprietary tools fail you, build"
        echo "your own and share it with the world."
        ;;
    httpd | apache2)
        echo "Apache: The web server that powered the early open internet."
        echo "Started as patches to NCSA httpd — its name literally comes"
        echo "from 'a patchy server.' Free to use, modify, and distribute."
        ;;
    mysql | mariadb)
        echo "MySQL: A dual-licensed database — GPL for open use, commercial"
        echo "license for proprietary products. A perfect example of how"
        echo "open source and business models can coexist."
        ;;
    vlc)
        echo "VLC: Built by students at École Centrale Paris who wanted to"
        echo "stream video over their campus network. LGPL/GPL licensed —"
        echo "plays virtually any format because freedom to adapt matters."
        ;;
    python3 | python)
        echo "Python: Governed by the PSF (Python Software Foundation)."
        echo "Its permissive license and community-driven development made"
        echo "it the world's most popular programming language."
        ;;
    firefox)
        echo "Firefox: A nonprofit browser built to keep the web open."
        echo "Mozilla's mission is internet health — not profit."
        ;;
    *)
        echo "$PACKAGE: An open source tool contributing to the shared"
        echo "commons of software that developers worldwide rely on."
        ;;
esac

echo "============================================================"
