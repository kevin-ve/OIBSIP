 Basic Firewall Configuration with UFW

Oasis Infobyte Cyber Security Internship, Task 2.

What is a firewall?

A firewall is a security guard for a computer's network connections. Every service on a computer listens on a numbered port (for example, web servers use 80 and 443, and remote login uses 22). The firewall checks each incoming and outgoing connection against a list of rules and decides to allow it or deny it. Without a firewall, every listening service is reachable by anyone on the network.

UFW(Uncomplicated Firewall) is a simple command-line front end for the Linux kernel's built-in firewall (netfilter). It lets you write rules in plain words, such as ufw deny http. The rules are checked inside the kernel before traffic reaches any program, so UFW protects every service on the machine without any link to the servers.

Environment

Kali Linux, running as my main operating system
UFW (installed with sudo apt install ufw)
The task card suggests a virtual machine. My computer has limited memory, so I ran the configuration directly on my own Kali system, and I tested only against my own machine.

Rules and why I chose them

ufw default deny incoming
Blocks all incoming traffic that has no rule. A "deny by default" policy is safer than trying to block every threat one by one.

ufw default allow outgoing
Allows connections that start on my machine, so browsing and updates keep working.

ufw allow ssh
Allows port 22, keeping remote administration possible. I add this rule before enabling the firewall so I cannot lock myself out.

ufw deny http
Blocks port 80. Plain HTTP is unencrypted, so anyone on the network could read the traffic.

ufw allow https
Allows port 443. HTTPS is encrypted, so serving it is safe.

ufw deny from 203.0.113.0/24
Blocks a whole range of 256 addresses, showing how to block an untrusted network with one rule. This range is reserved for documentation, so it is safe to use here.

ufw logging on
Records blocked traffic in the system log, which gives evidence and helps investigate attacks.

ufw enable
Turns the firewall on and keeps it on after reboot. Nothing is enforced until it is enabled.

Files

ufw_configuration.sh — installs UFW and applies every rule above, in order
local_test.sh — proves that port 80 is blocked, using a virtual visitor inside my own PC
screenshots/ — evidence of each stage

How to run

chmod +x ufw_configuration.sh local_test.sh

1. Test with the firewall off (the page should load)
sudo ufw disable
sudo ./local_test.sh

2. Apply the firewall
sudo ./ufw_configuration.sh

3. Verify the rules
sudo ufw status verbose

4. Test again (the request should time out)
sudo ./local_test.sh

To remove all rules and start again: sudo ufw reset.

How the denied traffic was tested

A second device is not needed. local_test.sh creates a virtual "visitor" (a Linux network namespace) connected to my PC by a virtual cable (a veth pair), starts a small web server on port 80, and has the visitor request the page with curl. Traffic from the visitor arrives on the virtual cable like traffic from any outside device, so UFW applies its rules to it.

Firewall off: the page loads.
Firewall on with deny http: the request times out, and the kernel log shows a UFW BLOCK line with DPT=80, which means destination port 80.

A deny rule silently drops the packets, so the sender waits until it times out. A reject rule would instead send back an immediate refusal.

Results

Add your own results here after you run the tests:

- screenshots/01-ufw-inactive.png: UFW before configuration
- screenshots/02-test-firewall-off.png: the page loads
- screenshots/03-ufw-status-verbose.png: the active rules

Ethics

All testing was done on my own computer. No external systems were scanned or attacked.

Author

NYOTA BASEKE Kevin, Cyber Security Intern at Oasis Infobyte

#oasisinfobyte
