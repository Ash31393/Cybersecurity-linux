# Architecture & System Design

## Overview Diagram

```
┌─────────────────────────────────────────────────────────────────┐
│                     WINDOWS HOST MACHINE                         │
│  (VS Code, Git, PowerShell, VirtualBox)                         │
├─────────────────────────────────────────────────────────────────┤
│                         VirtualBox VM                            │
│  ┌──────────────────────────────────────────────────────────┐   │
│  │            KALI LINUX (Penetration Testing)              │   │
│  │  - Metasploit Framework                                  │   │
│  │  - Wireshark (Network Analysis)                          │   │
│  │  - Burp Suite Community (Web Security)                   │   │
│  │  - Aircrack-ng (Wireless)                                │   │
│  │  - Custom Python/Bash scripts                            │   │
│  └──────────────────────────────────────────────────────────┘   │
└─────────────────────────────────────────────────────────────────┘
                              │
                              │ Network Bridge
                              │
                    ┌─────────┴─────────┐
                    │                   │
        ┌───────────────────┐  ┌──────────────────────┐
        │  RASPBERRY PI 400 │  │  External Monitor    │
        │  (16GB microSD)   │  │  (via HDMI Adapter)  │
        │                   │  │                      │
        │ ┌───────────────┐ │  │  • SSH Terminal      │
        │ │ Kali Linux    │ │  │  • VNC Desktop       │
        │ │ (Headless)    │ │  │  • Wireshark UI      │
        │ │               │ │  └──────────────────────┘
        │ │ • SSH Server  │ │
        │ │ • VNC Server  │ │
        │ │ • Tools       │ │
        │ │ • Labs        │ │
        │ └───────────────┘ │
        │                   │
        │ ┌───────────────┐ │
        │ │ Flipper Zero  │ │
        │ │ • RF Hacking  │ │
        │ │ • NFC/RFID    │ │
        │ │ • WiFi Module │ │
        │ │ • Video Game  │ │
        │ └───────────────┘ │
        └───────────────────┘
```

## Architecture Layers

### Layer 1: Host Environment (Windows)
**Purpose**: Development and VM management
- **Components**: VS Code, Git, PowerShell, VirtualBox
- **Responsibilities**: 
  - Source code management
  - Project coordination
  - VM hosting and snapshot management
  - Remote development

### Layer 2: Kali Linux VM (VirtualBox)
**Purpose**: Controlled penetration testing environment
- **Components**:
  - Metasploit Framework
  - Network scanning tools (nmap, Nessus)
  - Wireless tools (aircrack-ng, airodump)
  - Web testing (Burp Suite, sqlmap)
  - Packet analysis (Wireshark, tcpdump)

### Layer 3: Raspberry Pi 400
**Purpose**: Physical hardware testing platform
- **Components**:
  - Kali Linux ARM edition
  - SSH/VNC server for remote access
  - Flipper Zero interface
  - Lightweight testing tools
  - GPIO/hardware experiments

### Layer 4: Flipper Zero
**Purpose**: RF/NFC hardware hacking
- **Components**:
  - RF analyzer
  - NFC/RFID reader/writer
  - WiFi scanning module
  - Video game module
  - Custom payloads

## Network Architecture

```
┌─────────────────────────────────────────────────────┐
│              Network Topology                       │
├─────────────────────────────────────────────────────┤
│                                                     │
│  Windows Host        Raspberry Pi 400               │
│  192.168.x.100       192.168.x.101                  │
│      │                    │                         │
│      └────────┬───────────┘                         │
│               │                                     │
│         Router/Network                              │
│               │                                     │
│      ┌────────┼────────┐                            │
│      │        │        │                            │
│  Kali VM  Flipper Zero External Monitor             │
│  (Bridge) (USB)       (HDMI)                        │
│                                                     │
└─────────────────────────────────────────────────────┘
```

## Remote Access Strategy

### SSH Connection (Terminal Access)
```
Windows Host → SSH → Raspberry Pi 400 (Kali Linux ARM)
Command: ssh kali@192.168.x.101
```

### VNC Connection (Desktop Access)
```
Windows Host → VNC → Raspberry Pi 400 (Graphical Desktop)
Use: VNC Viewer application
```

### Flipper Zero Connection
```
Windows Host → USB → Flipper Zero
                  ↓
           Raspberry Pi 400 (via USB relay)
```

## Data Flow: Typical Lab Workflow

```
1. Design Phase
   ↓
2. Create VirtualBox Snapshot (safe point)
   ↓
3. Set up isolated network in VM
   ↓
4. Run penetration test tools
   ↓
5. Capture findings (screenshots, logs)
   ↓
6. Document in labs/[topic]/RESULTS.md
   ↓
7. Clean up VM or revert snapshot
   ↓
8. Commit to Git (no sensitive data)
```

## Tool Interaction Flow

```
┌────────────────┐
│ VS Code (Host) │ ← Edit and manage all code
└────────┬───────┘
         │
         ├─→ Git commits
         │
         ├─→ SSH to Raspberry Pi
         │   ├─→ Run bash scripts
         │   └─→ Control Flipper Zero
         │
         └─→ VirtualBox VM
             ├─→ Metasploit exploitation
             ├─→ Wireshark packet analysis
             └─→ Burp Suite web testing
```

## Security Isolation Design

```
┌──────────────────────────────────────────┐
│  Host System (Windows - Protected)       │
├──────────────────────────────────────────┤
│                                          │
│  ┌──────────────────────────────────┐   │
│  │  VirtualBox Container (Isolated) │   │
│  │  ┌────────────────────────────┐  │   │
│  │  │  Kali Linux VM             │  │   │
│  │  │  - Contained & Sandboxed   │  │   │
│  │  │  - Can be reverted         │  │   │
│  │  │  - Network bridge mode     │  │   │
│  │  └────────────────────────────┘  │   │
│  └──────────────────────────────────┘   │
│                                          │
│  ┌──────────────────────────────────┐   │
│  │  Raspberry Pi (Physical)         │   │
│  │  - Separate machine              │   │
│  │  - Can be powered down           │   │
│  │  - SSH isolated access           │   │
│  └──────────────────────────────────┘   │
│                                          │
└──────────────────────────────────────────┘
```

## Component Interactions

### When Testing Web Applications
```
Windows Host (Firefox)
    ↓ (HTTPS Traffic)
Burp Suite Proxy (Kali VM)
    ↓ (Intercept & Modify)
Target Application
```

### When Analyzing Network Traffic
```
Raspberry Pi (tcpdump/Wireshark)
    ↓ (Capture packets)
Save to .pcap file
    ↓ (SCP transfer)
Windows Host
    ↓ (Wireshark analysis)
Documentation
```

### When Testing RF/NFC
```
Flipper Zero (Hardware)
    ↓ (USB)
Raspberry Pi 400
    ↓ (SSH connection)
Analysis Scripts (Python)
    ↓ (Results)
Labs Documentation
```

## Deployment Strategy

### Development → Testing → Documentation Flow

```
1. Write in VS Code (Windows Host)
   ↓
2. Commit to Git (feature branch)
   ↓
3. Test in VirtualBox (isolated)
   ↓
4. If successful, test on Raspberry Pi
   ↓
5. Document findings
   ↓
6. Code review (self-review checklist)
   ↓
7. Merge to main
```

## Resource Allocation

| Component | Purpose | Resources |
|-----------|---------|-----------|
| Windows Host | Development hub | 4+ GB RAM allocated to VirtualBox |
| Kali VM | Controlled testing | 4-6 GB RAM, 40+ GB disk |
| Raspberry Pi | Hardware testing | 16GB SD card, network access |
| Flipper Zero | RF/NFC analysis | USB, battery powered |
| External Monitor | Remote visualization | HDMI via adapter |

## Scalability Considerations

### Adding More Labs
- Create new folder in `labs/[domain]/`
- Each lab is self-contained with own tools and documentation
- Can run multiple labs in parallel on different VMs

### Adding More Raspberry Pi Nodes
- Set up separate IP addresses
- Use SSH config for easy access
- Central command node possible with Ansible

### Tool Expansion
- Custom Python tools → `scripts/python/`
- Custom Bash scripts → `scripts/bash/`
- Custom Go tools → `scripts/go/` (compiled binaries)

---

**Last Updated**: December 2024
**Version**: 1.0
