#!/bin/bash
# =============================================================
# Script 3: Disk and Permission Auditor
# Author: Vedant Patidar | Reg No: 24BOE10066
# Course: Open Source Software | Capstone Project
# Audits key system directories and Git's config locations
# =============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp")

echo "============================================================"
echo "          DISK AND PERMISSION AUDITOR"
echo "============================================================"
echo ""
echo "--- System Directory Audit ---"
printf "%-20s %-25s %-10s\n" "Directory" "Permissions (type owner group)" "Size"
echo "--------------------------------------------------------------"

# --- Loop through each directory and report its details ---
for DIR in "${DIRS[@]}"; do
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using awk
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')
        # Get human-readable size, suppress permission errors with 2>/dev/null
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)
        printf "%-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        echo "$DIR — does not exist on this system"
    fi
done

echo ""
echo "--- Git Configuration Directory Audit ---"

# --- Check Git-specific config locations ---
# Git uses three config levels: system, global (user), and local (repo)
GIT_SYSTEM_CONFIG="/etc/gitconfig"
GIT_USER_CONFIG="$HOME/.gitconfig"
GIT_BINARY=$(which git 2>/dev/null)

echo ""
echo "Git config locations and their permissions:"
echo ""

# Check system-level git config (/etc/gitconfig)
if [ -f "$GIT_SYSTEM_CONFIG" ]; then
    SYS_PERMS=$(ls -l "$GIT_SYSTEM_CONFIG" | awk '{print $1, $3, $4}')
    echo "  [System]  $GIT_SYSTEM_CONFIG"
    echo "            Permissions: $SYS_PERMS"
else
    echo "  [System]  $GIT_SYSTEM_CONFIG — not found (no system-wide config set)"
fi

echo ""

# Check user-level git config (~/.gitconfig)
if [ -f "$GIT_USER_CONFIG" ]; then
    USER_PERMS=$(ls -l "$GIT_USER_CONFIG" | awk '{print $1, $3, $4}')
    USER_SIZE=$(du -sh "$GIT_USER_CONFIG" | cut -f1)
    echo "  [User]    $GIT_USER_CONFIG"
    echo "            Permissions: $USER_PERMS | Size: $USER_SIZE"
else
    echo "  [User]    $GIT_USER_CONFIG — not found (git not configured for this user)"
fi

echo ""

# Check where git binary lives
if [ -n "$GIT_BINARY" ]; then
    BIN_PERMS=$(ls -l "$GIT_BINARY" | awk '{print $1, $3, $4}')
    echo "  [Binary]  $GIT_BINARY"
    echo "            Permissions: $BIN_PERMS"
fi

echo ""
echo "  Note: Git runs as the current user — it does not require"
echo "  root/elevated privileges for normal operation. This is a"
echo "  deliberate security design: version control should be"
echo "  accessible to all users without admin rights."
echo "============================================================"
