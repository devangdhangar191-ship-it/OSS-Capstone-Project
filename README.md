# OSS Audit — Git
### Devang Dhangar | 24BCE10713 | Open Source Software — NGMC Course

---

## Chosen Software
**Git** — Version Control System | Licensed under GNU General Public License v2 (GPL v2)

---

## Repository Structure

```
oss-audit-24BCE10713/
├── script1_system_identity.sh       # System Identity Report
├── script2_package_inspector.sh     # FOSS Package Inspector
├── script3_disk_permission_auditor.sh  # Disk and Permission Auditor
├── script4_log_analyzer.sh          # Log File Analyzer
├── script5_manifesto_generator.sh   # Open Source Manifesto Generator
└── README.md
```

---

## Script Descriptions

### Script 1 — System Identity Report
Displays a formatted welcome screen showing the Linux distribution name, kernel version, current logged-in user, home directory, system uptime, date/time, and a message about the open-source license covering the OS and Git.

**Concepts used:** Variables, `echo`, command substitution `$()`, `/etc/os-release` parsing, basic output formatting.

---

### Script 2 — FOSS Package Inspector
Checks whether Git (or any specified package) is installed on the system. Detects the package manager (rpm or dpkg), displays version and license info, and uses a `case` statement to print a one-line philosophy note about the package.

**Concepts used:** `if-then-else`, `case` statement, `rpm -qi` / `dpkg -l`, `grep`, pipe operators.

---

### Script 3 — Disk and Permission Auditor
Loops through a list of important Linux directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, `/var`, `/usr`) and reports permissions, ownership (user/group), and disk usage for each. Also specifically audits Git's config file locations.

**Concepts used:** `for` loop, `ls -ld`, `awk`, `du -sh`, `cut`, conditional directory existence check.

---

### Script 4 — Log File Analyzer
Reads a log file line by line, counts how many lines contain a given keyword (default: "error"), and prints a summary with the last 5 matching lines. Accepts the log file path and keyword as command-line arguments. Includes a retry loop that falls back to common log file locations if the specified file is not found.

**Concepts used:** `while read` loop, `if-then`, counter variables, command-line arguments (`$1`, `$2`), `grep`, `tail`, retry loop pattern.

---

### Script 5 — Open Source Manifesto Generator
Interactively asks the user three questions and generates a personalised open-source philosophy statement using their answers. Saves the output to a `.txt` file named after the current user. Demonstrates the alias concept via comments.

**Concepts used:** `read -p` for user input, string concatenation, writing to file with `>` and `>>`, `date` command, `cat` for display, alias concept (commented demonstration).

---

## How to Run the Scripts

### Prerequisites
- A Linux system (Ubuntu, Fedora, Debian, CentOS, or any major distro)
- Bash shell (pre-installed on all Linux systems)
- Git installed: `sudo apt install git` (Ubuntu/Debian) or `sudo dnf install git` (Fedora/RHEL)

### Step 1 — Clone the repository
```bash
git clone https://github.com/<your-username>/oss-audit-24BCE10713.git
cd oss-audit-24BCE10713
```

### Step 2 — Make scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Step 3 — Run each script

**Script 1:**
```bash
./script1_system_identity.sh
```

**Script 2:**
```bash
./script2_package_inspector.sh
```

**Script 3:**
```bash
./script3_disk_permission_auditor.sh
```

**Script 4:**
```bash
# Basic usage (searches for "error" in syslog):
./script4_log_analyzer.sh /var/log/syslog

# Custom keyword:
./script4_log_analyzer.sh /var/log/syslog warning

# On Fedora/RHEL (different log path):
./script4_log_analyzer.sh /var/log/messages error
```

**Script 5:**
```bash
./script5_manifesto_generator.sh
# Follow the interactive prompts
```

---

## Dependencies
- `bash` (version 4.0 or higher)
- `git` — for Script 2 (package inspection)
- Standard GNU coreutils: `awk`, `grep`, `cut`, `du`, `df`, `ls`, `date`, `uname`, `whoami`, `uptime`
- All of the above are pre-installed on any standard Linux distribution

---

## Notes
- Script 3 uses `du -sh` on `/etc` and `/var/log` which may require `sudo` for full results on some systems. It will still run without sudo but may show partial sizes.
- Script 4 defaults to searching for "error" if no keyword is provided. On Ubuntu, use `/var/log/syslog`; on Fedora/RHEL, use `/var/log/messages`.
- Script 5 saves the manifesto to `manifesto_<username>.txt` in the current directory.
