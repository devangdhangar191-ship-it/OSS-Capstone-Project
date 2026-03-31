#!/bin/bash
# ============================================================
# Script 3: Disk and Permission Auditor
# Author: Devang Dhangar | Roll: 24BCE10713
# Course: Open Source Software | Chosen Software: Git
# Description: Loops through key Linux directories and reports
#              permissions, ownership, and disk usage for each.
#              Also checks Git's config directory specifically.
# ============================================================

# --- List of important system directories to audit ---
DIRS=("/etc" "/var/log" "/home" "/usr/bin" "/tmp" "/var" "/usr")

echo "================================================================"
echo "         DISK AND PERMISSION AUDITOR"
echo "================================================================"
echo ""
printf "  %-20s %-25s %-10s\n" "DIRECTORY" "PERMISSIONS (type/owner/group)" "SIZE"
echo "  --------------------------------------------------------------------"

# --- Loop through each directory using a for loop ---
for DIR in "${DIRS[@]}"; do

    # Check if the directory actually exists before inspecting it
    if [ -d "$DIR" ]; then
        # Extract permissions, owner, and group using ls and awk
        # ls -ld gives: drwxr-xr-x owner group ... dirname
        # awk extracts fields 1 (perms), 3 (owner), 4 (group)
        PERMS=$(ls -ld "$DIR" | awk '{print $1, $3, $4}')

        # Get human-readable size with du; suppress permission errors
        SIZE=$(du -sh "$DIR" 2>/dev/null | cut -f1)

        # Print formatted row
        printf "  %-20s %-25s %-10s\n" "$DIR" "$PERMS" "$SIZE"
    else
        # Directory does not exist on this system
        printf "  %-20s %s\n" "$DIR" "[NOT FOUND on this system]"
    fi

done

echo ""
echo "----------------------------------------------------------------"
echo "  GIT CONFIG DIRECTORY AUDIT (Chosen Software)"
echo "----------------------------------------------------------------"
echo ""

# --- Check Git's global config directory specifically ---
# Git stores global config in ~/.gitconfig and system config in /etc/gitconfig
GIT_CONFIG_DIRS=("/etc/gitconfig" "$HOME/.gitconfig" "$HOME/.git" "/usr/share/git-core")

for GDIR in "${GIT_CONFIG_DIRS[@]}"; do
    if [ -e "$GDIR" ]; then
        # -e checks both files and directories
        PERMS=$(ls -ld "$GDIR" | awk '{print $1, $3, $4}')
        echo "  [FOUND]  $GDIR"
        echo "           Permissions: $PERMS"
        echo ""
    else
        echo "  [ABSENT] $GDIR — not present on this system"
        echo ""
    fi
done

echo "----------------------------------------------------------------"
echo "  OVERALL DISK USAGE SUMMARY"
echo "----------------------------------------------------------------"
echo ""
# Show filesystem-level usage with df in human-readable format
df -h | grep -v "tmpfs\|devtmpfs\|udev" | head -10

echo ""
echo "================================================================"
echo "  NOTE: Permissions matter for security."
echo "  Directories like /etc should be root-owned (rwxr-xr-x)."
echo "  World-writable directories like /tmp (rwxrwxrwx) are"
echo "  intentionally open but should be monitored carefully."
echo "================================================================"
