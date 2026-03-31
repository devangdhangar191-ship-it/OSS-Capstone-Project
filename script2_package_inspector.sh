#!/bin/bash
# ============================================================
# Script 2: FOSS Package Inspector
# Author: Devang Dhangar | Roll: 24BCE10713
# Course: Open Source Software | Chosen Software: Git
# Description: Checks if a FOSS package is installed,
#              displays its version/license info, and prints
#              a philosophy note using a case statement.
# ============================================================

# --- Set the package to inspect ---
PACKAGE="git"   # Our chosen software for the audit

echo "================================================================"
echo "         FOSS PACKAGE INSPECTOR"
echo "================================================================"
echo ""
echo "  Checking package: $PACKAGE"
echo ""

# --- Detect the package manager and check installation ---
# Different distros use different package managers (rpm vs dpkg)
if command -v rpm &>/dev/null; then
    # RPM-based distro (Fedora, CentOS, RHEL)
    PKG_MANAGER="rpm"
    if rpm -q "$PACKAGE" &>/dev/null; then
        INSTALLED=true
        echo "  [OK] $PACKAGE is INSTALLED (rpm-based system)"
        echo ""
        echo "  --- Package Details ---"
        # Extract key fields: Version, License, and Summary
        rpm -qi "$PACKAGE" | grep -E "^Version|^License|^Summary"
    else
        INSTALLED=false
        echo "  [!!] $PACKAGE is NOT installed on this system."
        echo "  To install: sudo dnf install $PACKAGE"
    fi
elif command -v dpkg &>/dev/null; then
    # Debian-based distro (Ubuntu, Debian)
    PKG_MANAGER="dpkg"
    if dpkg -l "$PACKAGE" 2>/dev/null | grep -q "^ii"; then
        INSTALLED=true
        echo "  [OK] $PACKAGE is INSTALLED (dpkg-based system)"
        echo ""
        echo "  --- Package Details ---"
        # Show version and description from dpkg
        dpkg -l "$PACKAGE" | grep "^ii" | awk '{print "  Version : " $3}'
        # Try apt-cache for more info if available
        if command -v apt-cache &>/dev/null; then
            apt-cache show "$PACKAGE" 2>/dev/null | grep -E "^Version|^License|^Description" | head -5
        fi
    else
        INSTALLED=false
        echo "  [!!] $PACKAGE is NOT installed on this system."
        echo "  To install: sudo apt install $PACKAGE"
    fi
else
    # Fallback: check if the binary exists in PATH
    PKG_MANAGER="binary-check"
    if command -v "$PACKAGE" &>/dev/null; then
        INSTALLED=true
        echo "  [OK] $PACKAGE binary found at: $(which $PACKAGE)"
        echo "  Version: $($PACKAGE --version 2>/dev/null | head -1)"
    else
        INSTALLED=false
        echo "  [!!] $PACKAGE not found."
    fi
fi

echo ""
echo "----------------------------------------------------------------"
echo "  OPEN SOURCE PHILOSOPHY NOTE"
echo "----------------------------------------------------------------"
echo ""

# --- Case statement: prints a philosophy note for each known package ---
# This demonstrates how different FOSS tools reflect open-source values
case "$PACKAGE" in
    git)
        echo "  Git: Born out of Linus Torvalds' frustration with proprietary"
        echo "  version control. When BitKeeper revoked free access to kernel"
        echo "  developers in 2005, Linus built Git in just two weeks."
        echo "  Today it is the universal foundation of collaborative coding."
        ;;
    httpd | apache2)
        echo "  Apache: The web server that built the open internet."
        echo "  A 'patch' server built by a group of volunteers in 1995"
        echo "  that went on to power over 30% of all websites globally."
        ;;
    mysql | mariadb)
        echo "  MySQL: Open source at the heart of millions of applications."
        echo "  Its dual-licensing model (GPL + commercial) is a masterclass"
        echo "  in how companies can profit from open-source software."
        ;;
    vlc)
        echo "  VLC: Built by students at Ecole Centrale Paris who simply"
        echo "  wanted to stream video on their campus network. Proof that"
        echo "  open-source tools built for personal need can serve the world."
        ;;
    firefox)
        echo "  Firefox: A nonprofit's fight to keep the web open."
        echo "  When Internet Explorer had 95% market share, Mozilla proved"
        echo "  that community-driven development could challenge corporate monopoly."
        ;;
    python3 | python)
        echo "  Python: A language designed entirely by community consensus."
        echo "  Guido van Rossum created it as a hobby project — it became"
        echo "  the world's most popular programming language through openness."
        ;;
    *)
        # Default case for any other package
        echo "  $PACKAGE: An open-source tool contributing to the shared"
        echo "  commons of software — free to use, study, modify, and share."
        ;;
esac

echo ""
echo "================================================================"
