#!/bin/bash
# =============================================================
# Script 1: System Identity Report
# Author: Vedant Patidar | Reg No: 24BOE10066
# Course: Open Source Software | Capstone Project
# Software Audited: Git (GPL v2)
# =============================================================

# --- Student Details (fill these in before submission) ---
STUDENT_NAME="Vedant Patidar"
REG_NUMBER="24BOE10066"
SOFTWARE_CHOICE="Git"
SOFTWARE_LICENSE="GNU General Public License v2 (GPL v2)"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version
DISTRO=$(cat /etc/os-release | grep PRETTY_NAME | cut -d= -f2 | tr -d '"')  # Distro name
USER_NAME=$(whoami)                         # Current logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable uptime
CURRENT_DATE=$(date '+%A, %d %B %Y')        # e.g. Monday, 01 January 2025
CURRENT_TIME=$(date '+%H:%M:%S')            # e.g. 14:30:00
GIT_VERSION=$(git --version 2>/dev/null || echo "Git not installed")  # Git version if present

# --- Display the report ---
echo "============================================================"
echo "       OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "============================================================"
echo ""
echo "  Student     : $STUDENT_NAME ($REG_NUMBER)"
echo "  Audit Target: $SOFTWARE_CHOICE"
echo "------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Logged in as : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date         : $CURRENT_DATE"
echo "  Time         : $CURRENT_TIME"
echo "------------------------------------------------------------"
echo "  SOFTWARE UNDER AUDIT"
echo "------------------------------------------------------------"
echo "  Installed    : $GIT_VERSION"
echo "  License      : $SOFTWARE_LICENSE"
echo ""
echo "  License Note : GPL v2 guarantees four essential freedoms —"
echo "                 to run, study, share, and modify the software."
echo "                 Any distribution of modified versions must also"
echo "                 be released under GPL v2 (copyleft principle)."
echo "============================================================"
