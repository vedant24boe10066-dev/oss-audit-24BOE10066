# OSS Audit — Git
### Open Source Software Capstone Project | VITyarthi

| Field | Details |
|---|---|
| **Student Name** | Vedant Patidar |
| **Registration Number** | 24BOE10066 |
| **Software Audited** | Git |
| **License** | GNU General Public License v2 (GPL v2) |
| **Course** | Open Source Software — Units 1–5 |

---

## About This Project

This repository is part of the Open Source Audit capstone project. It contains five shell scripts that demonstrate practical Linux skills while exploring the open-source nature of Git — a distributed version control system created by Linus Torvalds in 2005.

---

## Repository Structure

```
├── README.md                          ← This file
├── script1_system_identity.sh         ← System Identity Report
├── script2_package_inspector.sh       ← FOSS Package Inspector
├── script3_disk_permission_auditor.sh ← Disk and Permission Auditor
├── script4_log_analyzer.sh            ← Log File Analyzer
└── script5_manifesto_generator.sh     ← Open Source Manifesto Generator
```

---

## Scripts Overview

### Script 1 — System Identity Report
Displays a welcome-screen style report showing the Linux distribution, kernel version, logged-in user, home directory, system uptime, current date/time, and the open-source license covering the OS. Demonstrates: variables, `echo`, command substitution with `$()`, and basic output formatting.

### Script 2 — FOSS Package Inspector
Checks whether Git is installed on the system, detects the package manager (RPM or DEB), retrieves version and license info, and uses a `case` statement to print a philosophy note about the package. Demonstrates: `if-then-else`, `case` statement, `rpm -qi` / `dpkg -l`, pipe with `grep`.

### Script 3 — Disk and Permission Auditor
Loops through key system directories (`/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`) and reports permissions, owner, and size for each. Also audits Git's own config file locations (`/etc/gitconfig` and `~/.gitconfig`). Demonstrates: `for` loop, `ls -ld`, `du -sh`, `awk`, `cut`.

### Script 4 — Log File Analyzer
Reads a log file line by line, counts occurrences of a keyword (default: `error`), includes a retry loop if the file is empty, and prints the last 5 matching lines. Demonstrates: `while read` loop, `if-then`, counter variables, command-line arguments (`$1`, `$2`), `grep`, `tail`.

### Script 5 — Open Source Manifesto Generator
Interactively asks the user three questions and composes a personalised open-source philosophy statement, saving it to a `.txt` file. Includes a demonstration of the alias concept. Demonstrates: `read` for user input, string concatenation, writing to a file with `>` and `>>`, `date` command, alias concept.

---

## How to Run Each Script on Linux

### Prerequisites
- A Linux system (Ubuntu, Debian, Fedora, RHEL, or any distro)
- Bash shell (pre-installed on all Linux distributions)
- Git installed: `sudo apt install git` (Ubuntu) or `sudo dnf install git` (Fedora)

### Setup — make scripts executable
```bash
chmod +x script1_system_identity.sh
chmod +x script2_package_inspector.sh
chmod +x script3_disk_permission_auditor.sh
chmod +x script4_log_analyzer.sh
chmod +x script5_manifesto_generator.sh
```

### Run Script 1 — System Identity Report
```bash
./script1_system_identity.sh
```
No arguments needed. Displays system info and Git's license details.

### Run Script 2 — FOSS Package Inspector
```bash
./script2_package_inspector.sh
```
No arguments needed. Checks if Git is installed and prints a philosophy note.

### Run Script 3 — Disk and Permission Auditor
```bash
./script3_disk_permission_auditor.sh
```
No arguments needed. Audits `/etc`, `/var/log`, `/home`, `/usr/bin`, `/tmp`, and Git config files.

### Run Script 4 — Log File Analyzer
```bash
# Basic usage (searches for 'error' by default)
./script4_log_analyzer.sh /var/log/syslog

# Search for a specific keyword
./script4_log_analyzer.sh /var/log/syslog WARNING

# On RHEL/Fedora use /var/log/messages instead
./script4_log_analyzer.sh /var/log/messages error
```
**Arguments:** `$1` = path to log file (required), `$2` = keyword to search (optional, default: `error`)

### Run Script 5 — Manifesto Generator
```bash
./script5_manifesto_generator.sh
```
Interactive. Answer three prompts. A `manifesto_<username>.txt` file is created in the current directory.

---

## Dependencies

| Dependency | Purpose | Install Command |
|---|---|---|
| `bash` | Shell interpreter for all scripts | Pre-installed on all Linux distros |
| `git` | The software being audited (Script 2) | `sudo apt install git` / `sudo dnf install git` |
| `coreutils` | `du`, `ls`, `date`, `cut`, `tail` | Pre-installed |
| `grep` | Pattern matching in Scripts 2 & 4 | Pre-installed |
| `awk` | Field extraction in Scripts 1 & 3 | Pre-installed (`gawk` package if missing) |

All dependencies are open source. No additional installations are required beyond Git itself.

---

## License

The shell scripts in this repository are submitted as coursework for educational purposes.
Git itself is licensed under the **GNU General Public License v2 (GPL v2)**.
