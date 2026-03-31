#!/bin/bash
# ============================================================
# Script 1: System Identity Report
# Author: Devang Dhangar | Roll: 24BCE10713
# Course: Open Source Software | Chosen Software: Git
# Description: Displays a welcome screen with system info
#              and identifies the open-source license of the OS.
# ============================================================

# --- Student details (change these before submission) ---
STUDENT_NAME="Devang Dhangar"
ROLL_NUMBER="24BCE10713"
SOFTWARE_CHOICE="Git"

# --- Gather system information using command substitution ---
KERNEL=$(uname -r)                          # Kernel version
USER_NAME=$(whoami)                         # Currently logged-in user
HOME_DIR=$HOME                              # Home directory of current user
UPTIME=$(uptime -p)                         # Human-readable system uptime
DATE_TIME=$(date '+%d %B %Y, %H:%M:%S')    # Current date and time

# --- Get Linux distribution name from /etc/os-release ---
# This file exists on all modern Linux distributions
if [ -f /etc/os-release ]; then
    DISTRO=$(grep -w "PRETTY_NAME" /etc/os-release | cut -d= -f2 | tr -d '"')
else
    DISTRO="Unknown Linux Distribution"
fi

# --- Determine OS license ---
# Linux distributions are typically covered by GPL v2
OS_LICENSE="GNU General Public License v2 (GPL v2)"

# --- Display formatted output ---
echo "================================================================"
echo "         OPEN SOURCE AUDIT — SYSTEM IDENTITY REPORT"
echo "================================================================"
echo ""
echo "  Student     : $STUDENT_NAME"
echo "  Roll No.    : $ROLL_NUMBER"
echo "  Software    : $SOFTWARE_CHOICE"
echo ""
echo "----------------------------------------------------------------"
echo "  SYSTEM INFORMATION"
echo "----------------------------------------------------------------"
echo "  Distribution : $DISTRO"
echo "  Kernel       : $KERNEL"
echo "  Logged-in As : $USER_NAME"
echo "  Home Dir     : $HOME_DIR"
echo "  Uptime       : $UPTIME"
echo "  Date & Time  : $DATE_TIME"
echo ""
echo "----------------------------------------------------------------"
echo "  LICENSE INFORMATION"
echo "----------------------------------------------------------------"
echo "  This Linux OS is covered under:"
echo "  $OS_LICENSE"
echo ""
echo "  Git (chosen software) is also licensed under GPL v2."
echo "  This means: you are free to run, study, modify, and"
echo "  redistribute the software — but any modifications must"
echo "  also remain open source under the same license."
echo "================================================================"
