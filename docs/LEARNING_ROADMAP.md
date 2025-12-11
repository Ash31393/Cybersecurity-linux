# Structured Learning Roadmap

**Duration**: 4-6 months of consistent practice (10-15 hours/week)
**Progression**: Beginner → Intermediate → Advanced

---

## Phase 1: Foundations (Weeks 1-4)

### Goal: Understand core concepts and tools

#### Lab 1.1: Linux Command Line Mastery
**Duration**: 1 week
**Platform**: Raspberry Pi or Kali VM
**Topics**:
- File system navigation (`cd`, `ls`, `find`)
- File manipulation (`cp`, `mv`, `rm`, `chmod`)
- Process management (`ps`, `kill`, `systemctl`)
- Package management (`apt`, `apt-get`)
- Text processing (`grep`, `sed`, `awk`)

**Hands-on**:
```bash
# Navigate project structure
# Create and manage files with proper permissions
# Write your first bash script to organize lab files
```

**Deliverable**: `labs/linux-hardening/01-linux-basics/lab-report.md`

---

#### Lab 1.2: Networking Fundamentals
**Duration**: 1 week
**Platform**: Kali VM + Raspberry Pi
**Topics**:
- OSI Model and TCP/IP
- IP addressing and subnetting
- DNS and DHCP basics
- Network tools overview (ping, traceroute, netstat, ss)

**Hands-on**:
```bash
# On Raspberry Pi:
ping google.com                 # Verify connectivity
traceroute example.com          # Trace network path
netstat -tuln                   # View listening ports
ip addr show                    # Check network config
```

**Deliverable**: Network topology diagram + notes in `labs/network-security/01-networking-basics/`

---

#### Lab 1.3: Introduction to Kali Linux
**Duration**: 1 week
**Platform**: Kali VM
**Topics**:
- Kali Linux philosophy and tools
- Tool categories
- Package managers and custom builds
- Lab isolation and snapshots

**Hands-on**:
```bash
# Start Kali VM and explore
uname -a                        # System info
apt search penetration          # Available tools
man nmap                        # Tool documentation

# Create multiple snapshots:
# Snapshot 1: "Fresh Install"
# Snapshot 2: "After Network Tools"
```

**Deliverable**: Kali tools inventory in `docs/TOOLS_REFERENCE.md`

---

#### Lab 1.4: Vim/Neovim Essentials
**Duration**: 1 week
**Platform**: Raspberry Pi (remote via SSH)
**Topics**:
- Vim modes and navigation
- Basic editing and saving
- Essential plugins and configuration
- Using Vim in terminal environments

**Hands-on**:
```bash
# SSH into Raspberry Pi
ssh raspberry-pi

# Practice vim
vim test-file.txt

# Edit this project README using vim
vim remote-setup/README.md

# Configure your .vimrc
```

**Deliverable**: Vim configuration file + cheat sheet in `remote-setup/vim-config/`

---

## Phase 2: Network Security (Weeks 5-10)

### Goal: Learn network analysis and basic exploitation

#### Lab 2.1: Packet Analysis with Wireshark
**Duration**: 1.5 weeks
**Platform**: Kali VM
**Topics**:
- Packet structure and layers
- Wireshark interface and filters
- Protocol analysis (TCP, UDP, DNS, HTTP)
- Identifying anomalies

**Hands-on**:
```bash
# Capture local traffic
sudo wireshark

# Filter examples:
# ip.src == 192.168.1.100
# tcp.flags.syn == 1
# dns.flags.response == 1
```

**Deliverable**: `labs/network-security/01-packet-analysis/pcap-analysis-report.md`

---

#### Lab 2.2: Network Scanning with Nmap
**Duration**: 1.5 weeks
**Platform**: Kali VM (target: Raspberry Pi or internal network)
**Topics**:
- Nmap fundamentals
- Scan types (SYN, UDP, ACK)
- Service and OS detection
- Aggressive scans and timing

**Hands-on**:
```bash
# Ping scan
nmap -sn 192.168.1.0/24

# Port scan
nmap -sV <target-ip>

# OS detection
nmap -A <target-ip>

# Scan your Raspberry Pi
nmap -sV <pi-ip>
```

**Deliverable**: Network map document in `labs/network-security/02-nmap-scanning/`

---

#### Lab 2.3: Vulnerability Assessment
**Duration**: 2 weeks
**Platform**: Kali VM
**Topics**:
- Vulnerability databases (CVE, NVD)
- Nessus Community Edition setup
- OpenVAS introduction
- Vulnerability classification and severity

**Hands-on**:
```bash
# Using Nessus Community (requires account)
# Scan an intentionally vulnerable VM (DVWA/WebGoat)

# Document findings:
# - Type of vulnerability
# - Severity rating
# - Remediation steps
```

**Deliverable**: `labs/network-security/03-vulnerability-assessment/findings.md`

---

#### Lab 2.4: Network Traffic Manipulation
**Duration**: 2 weeks
**Platform**: Kali VM
**Topics**:
- ARP spoofing and MITM attacks
- DNS spoofing
- SSL/TLS interception
- Ethical implications and lab isolation

**Hands-on**:
```bash
# Arpspoof (in isolated lab only!)
# Bettercap traffic analysis
# mitmproxy for web traffic interception

# Set up intentional targets in lab network
```

**Deliverable**: `labs/network-security/04-traffic-manipulation/lab-notes.md`

---

## Phase 3: Web Application Security (Weeks 11-15)

### Goal: Identify and exploit web vulnerabilities

#### Lab 3.1: Web Basics and Burp Suite
**Duration**: 1.5 weeks
**Platform**: Kali VM
**Topics**:
- HTTP/HTTPS fundamentals
- Request/response cycle
- Burp Suite Community features
- Proxy configuration

**Hands-on**:
```bash
# Start Burp Suite
burpsuite &

# Configure browser proxy
# Intercept requests from DVWA

# Practice: Modify requests and responses
# Understand web application flow
```

**Deliverable**: `labs/web-security/01-burp-basics/guide.md`

---

#### Lab 3.2: OWASP Top 10 Vulnerabilities
**Duration**: 2 weeks
**Platform**: Kali VM + DVWA/WebGoat
**Topics**:
- SQL Injection
- Cross-Site Scripting (XSS)
- CSRF attacks
- Authentication flaws
- Security misconfiguration

**Hands-on**:
```bash
# Setup DVWA (Damn Vulnerable Web App)
# For each vulnerability:
# 1. Understand the flaw
# 2. Craft an exploit
# 3. Document the attack
# 4. Learn remediation

# Test each OWASP Top 10 item
```

**Deliverable**: `labs/web-security/02-owasp-top10/[vulnerability-name]/exploit.md`

---

#### Lab 3.3: Automated Web Scanning
**Duration**: 1.5 weeks
**Platform**: Kali VM
**Topics**:
- SQLmap for SQL injection
- Nikto web scanner
- OWASP ZAP scanning
- Report generation

**Hands-on**:
```bash
# SQL Injection scanning
sqlmap -u "http://target/page?id=1" --dbs

# Web vulnerability scanning
nikto -h http://target

# OWASP ZAP automated scan
```

**Deliverable**: Scan reports and analysis in `labs/web-security/03-automated-scanning/`

---

## Phase 4: Wireless Security (Weeks 16-20)

### Goal: Understand WiFi security and analysis

#### Lab 4.1: Wireless Fundamentals
**Duration**: 1.5 weeks
**Platform**: Raspberry Pi + Flipper Zero
**Topics**:
- WiFi standards (802.11 a/b/g/n/ac)
- Encryption types (WEP, WPA, WPA2, WPA3)
- Frequency and channels
- Signal strength and range

**Hands-on**:
```bash
# On Raspberry Pi, list wireless interfaces
iwconfig

# Scan available networks
iwlist scan

# Use iw tool
iw dev wlan0 link
iw dev wlan0 scan
```

**Deliverable**: WiFi security documentation in `labs/wireless-security/01-wifi-basics/`

---

#### Lab 4.2: WiFi Scanning with Aircrack-ng
**Duration**: 1.5 weeks
**Platform**: Raspberry Pi (in lab network)
**Topics**:
- Aircrack-ng suite tools
- Passive packet capture
- Handshake capture
- Frame analysis

**Hands-on**:
```bash
# Monitor mode (your own networks only)
sudo airmon-ng start wlan0

# Scan networks
sudo airodump-ng wlan0mon

# Capture handshakes
sudo airodump-ng -c 6 -w handshake wlan0mon
```

**Deliverable**: `labs/wireless-security/02-aircrack-ng/capture-analysis.md`

---

#### Lab 4.3: Flipper Zero RF Analysis
**Duration**: 2 weeks
**Platform**: Flipper Zero + Raspberry Pi
**Topics**:
- RF spectrum basics
- Sub-GHz communications
- Signal capture and analysis
- Replay attacks (ethical)

**Hands-on**:
```bash
# Using Flipper Zero:
# 1. Access RF Analyzer
# 2. Scan for signals in area
# 3. Identify known protocols
# 4. Capture interesting signals
# 5. Analyze frequency and patterns

# Document findings
```

**Deliverable**: `labs/hardware-hacking/01-flipper-rf-analysis/findings.md`

---

#### Lab 4.4: Flipper Zero NFC/RFID
**Duration**: 1.5 weeks
**Platform**: Flipper Zero
**Topics**:
- NFC technology
- RFID protocols
- Card cloning (ethical)
- Tag reading and emulation

**Hands-on**:
```bash
# Using Flipper Zero NFC app:
# 1. Read available NFC tags
# 2. Identify tag type and data
# 3. Create clones (your own tags)
# 4. Test emulation

# Test with:
# - Your own access badges
# - Credit cards (read-only)
# - RFID tags
```

**Deliverable**: `labs/hardware-hacking/02-nfc-rfid/test-results.md`

---

## Phase 5: Linux Hardening & System Security (Weeks 21-24)

### Goal: Secure Linux systems against attacks

#### Lab 5.1: User and Permissions Management
**Duration**: 1 week
**Platform**: Raspberry Pi
**Topics**:
- User and group management
- File permissions (chmod, chown)
- sudo configuration
- Access control lists (ACL)

**Hands-on**:
```bash
# Create test users and groups
sudo useradd testuser
sudo usermod -aG sudo testuser

# Practice permissions
chmod 700 private-file
chmod 644 readable-file

# Test sudo restrictions
visudo
```

**Deliverable**: `labs/linux-hardening/01-permissions/hardening-guide.md`

---

#### Lab 5.2: Firewall Configuration
**Duration**: 1 week
**Platform**: Raspberry Pi
**Topics**:
- Iptables and netfilter
- UFW (Uncomplicated Firewall)
- Rules and policies
- Logging and monitoring

**Hands-on**:
```bash
# UFW setup
sudo ufw enable
sudo ufw allow ssh
sudo ufw allow http
sudo ufw allow https
sudo ufw deny 8080

# Check rules
sudo ufw status verbose

# View logs
sudo tail -f /var/log/ufw.log
```

**Deliverable**: Firewall configuration documentation in `linux-hardening/02-firewall/`

---

#### Lab 5.3: SSH Hardening
**Duration**: 1 week
**Platform**: Raspberry Pi
**Topics**:
- SSH protocol and security
- Key-based authentication
- SSH daemon configuration
- Fail2ban for brute force protection

**Hands-on**:
```bash
# Already using key auth! Now harden:
sudo nano /etc/ssh/sshd_config

# Key changes:
# PermitRootLogin no
# PasswordAuthentication no
# AllowUsers kali
# Port 2222 (change default)

sudo systemctl restart ssh
```

**Deliverable**: Hardened SSH config in `remote-setup/ssh-hardening/`

---

#### Lab 5.4: System Auditing and Monitoring
**Duration**: 1 week
**Platform**: Raspberry Pi
**Topics**:
- auditd (Linux Audit Framework)
- Log monitoring
- Intrusion detection (aide, rkhunter)
- Centralized logging

**Hands-on**:
```bash
# Install auditd
sudo apt install auditd audispd-plugins

# Monitor file access
sudo auditctl -w /etc/passwd -p wa -k passwd_changes

# Check logs
sudo ausearch -k passwd_changes
```

**Deliverable**: `labs/linux-hardening/04-monitoring/audit-report.md`

---

## Phase 6: Capstone Projects (Weeks 25-26)

### Project 1: Complete Network Penetration Test
**Objective**: Conduct authorized pentest on lab network
**Deliverables**:
- Reconnaissance report
- Vulnerability assessment
- Exploitation documentation
- Remediation recommendations
- Professional pentest report

**Location**: `projects/project-1-network-pentest/`

---

### Project 2: Web Application Security Audit
**Objective**: Audit intentionally vulnerable web app
**Deliverables**:
- Code review findings
- Vulnerability test results
- Risk assessment
- Remediation code examples
- Security recommendations

**Location**: `projects/project-2-web-security-audit/`

---

### Project 3: Custom Security Tool Development
**Objective**: Create practical security automation tool
**Examples**:
- Network scanner with alerts
- Log analyzer for security events
- WiFi quality monitoring tool
- Flipper Zero analysis toolkit
- Vulnerability reporter

**Location**: `projects/project-3-custom-tool/`

---

## Supplementary Learning Tracks

### Python for Security (Parallel)
**Used In**: All phases
**Topics**:
- Socket programming (network tools)
- Subprocess and automation
- Libraries: requests, paramiko, scapy
- Exploit writing

**Scripts Location**: `scripts/python/`

---

### Bash Scripting for Automation (Parallel)
**Used In**: All phases
**Topics**:
- Bash fundamentals
- System administration
- Tool chaining and piping
- Cron jobs and automation

**Scripts Location**: `scripts/bash/`

---

### Git and Code Review (Parallel)
**Used In**: All phases
**Topics**:
- Feature branch workflow
- Commit messages
- Pull requests
- Code review process
- Merge conflicts

---

## Practice Lab Environment Setup

### Safe Testing Network
Create an isolated network in VirtualBox:
```
VirtualBox Host-only Network
├── Kali Linux (Attacker)
├── DVWA (Vulnerable Web)
├── Metasploitable (Vulnerable Linux)
└── Windows Server (Vulnerable Windows)
```

### Intentionally Vulnerable Applications
- **DVWA** - Damn Vulnerable Web App
- **WebGoat** - OWASP training app
- **Metasploitable** - Vulnerable Linux
- **HackTheBox** - Online CTF challenges
- **TryHackMe** - Guided labs

---

## Progress Tracking Template

```markdown
# Learning Progress Log

## Week [X]

### Labs Completed
- [ ] Lab Name - Date Completed
- [ ] Lab Name - Date Completed

### Key Learnings
- Learning point 1
- Learning point 2

### Challenges Encountered
- Challenge 1: Solution
- Challenge 2: Solution

### Next Week Goals
- Goal 1
- Goal 2

### Code/Docs Created
- File 1: Purpose
- File 2: Purpose
```

---

## Recommended Schedule (10-15 hours/week)

- **Monday-Wednesday**: Lab work (6-8 hours)
- **Thursday**: Documentation and code review (2 hours)
- **Friday-Sunday**: Project work + self-study (3-5 hours)

---

## Assessment Checklist

By completion of each phase, you should be able to:

### Phase 1: Foundations
- [ ] Navigate Linux command line confidently
- [ ] Understand network fundamentals
- [ ] Use Vim for editing files
- [ ] Recognize Kali tools by category

### Phase 2: Network Security
- [ ] Capture and analyze network traffic
- [ ] Perform network reconnaissance
- [ ] Identify common vulnerabilities
- [ ] Understand network security concepts

### Phase 3: Web Security
- [ ] Intercept and modify HTTP requests
- [ ] Identify OWASP Top 10 vulnerabilities
- [ ] Exploit web application flaws
- [ ] Write web security reports

### Phase 4: Wireless Security
- [ ] Analyze WiFi networks
- [ ] Use RF analysis tools
- [ ] Understand wireless encryption
- [ ] Use Flipper Zero for RF/NFC analysis

### Phase 5: Linux Hardening
- [ ] Harden Linux systems
- [ ] Configure security controls
- [ ] Monitor system activity
- [ ] Create security policies

### Phase 6: Advanced
- [ ] Conduct independent penetration tests
- [ ] Write custom security tools
- [ ] Manage security projects professionally
- [ ] Document findings professionally

---

**Last Updated**: December 2024
**Version**: 1.0
**Estimated Completion**: 4-6 months
