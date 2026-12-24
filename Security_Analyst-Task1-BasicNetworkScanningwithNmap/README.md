# Basic Network Scanning with Nmap

Oasis Infobyte Cyber Security Internship, Task 1.

## What is Nmap?

Nmap ("Network Mapper") is a free, open-source tool that sends carefully built packets to a computer and reads the replies. From the replies it can tell which **ports** are open, which **services** are listening behind them, and often guess which **operating system** is running. It is one of the most widely used tools in network security, for both attackers mapping a target and defenders checking their own systems.

## Why does network scanning matter?

Every open port is a door into a computer. Attackers scan networks to find doors that should be closed, so defenders should scan their own systems first, to find and close those same doors before anyone else does. A scan shows the **attack surface** of a machine: everything on it that could potentially be attacked. Regular scanning helps catch forgotten or unknown services, outdated software, and misconfigurations early.

## Ethical use

Only scan computers and networks that you own or have **written permission** to test. Scanning other people's systems without permission can be illegal. In this task, every scan targeted **127.0.0.1**, which always means "this computer" — so only my own machine was scanned, never anyone else's.

## Installation

Nmap is included in Kali Linux, but it is good practice to check for and install updates before relying on its results:

```
nmap --version
sudo apt update
sudo apt install nmap -y
sudo apt install --only-upgrade nmap -y
```

The last line upgrades Nmap to the newest version available in Kali's repositories, without touching any other installed package.

## Scans performed

| Scan | Command | What it does |
|---|---|---|
| Basic | `nmap 127.0.0.1` | Checks common ports and lists which are open |
| Service version | `nmap -sV 127.0.0.1` | Connects to each open port and tries to identify the exact program and version behind it |
| OS detection | `sudo nmap -O 127.0.0.1` | Studies how the system responds and guesses the operating system. Needs administrator rights |

## Results and port analysis

The full write-up — objective, methodology, the complete scan results, a security analysis of every open port (what it does, how confident the identification is, and the risk it poses), and a conclusion — is in **`nmap_scan_results.txt`**.

A key finding worth highlighting: two of the four open ports (3001 and 7070) were only **guessed** by Nmap based on their port number, not confirmed. A deeper version scan also could not confirm them, and for port 3001 the raw data pointed to something different from Nmap's guess. This is documented in detail in the results file, and is an important lesson: an automated tool's guess should always be checked before it is trusted.

## Files

| File | Purpose |
|---|---|
| `nmap_scan.sh` | Script that runs the three scans and saves the output |
| `nmap_scan_results.txt` | The structured report with the real findings |
| `screenshots/` | Terminal screenshots of each scan |

## Author

Nyota Baseke Kevin, Cyber Security Intern at Oasis Infobyte

#oasisinfobyte
