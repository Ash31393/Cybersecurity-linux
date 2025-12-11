# Network Security - Lab 1: Networking Fundamentals

## Overview
Introduction to computer networking concepts essential for security testing.

## Learning Objectives
- [ ] Understand OSI model layers
- [ ] Know TCP/IP stack
- [ ] Understand IP addressing and subnetting
- [ ] Master basic networking commands
- [ ] Analyze network traffic manually

## Prerequisites
- Raspberry Pi or Kali VM running
- Basic Linux command line knowledge
- Network connectivity

## Instructions

### Part 1: OSI Model Review
Study the 7 layers:
1. Physical
2. Data Link
3. Network
4. Transport
5. Session
6. Presentation
7. Application

Map common protocols to each layer.

### Part 2: Network Reconnaissance
```bash
# Get your IP configuration
ip addr show
# or
ifconfig

# Show routing table
ip route
# or
route -n

# Show network interfaces
ip link

# Test DNS resolution
nslookup google.com
dig google.com
host google.com

# Check if host is reachable
ping google.com

# Trace route to destination
traceroute google.com
tracert google.com (Windows)

# Get local network info
arp -a             # ARP cache
ip neigh           # Linux neighbor table

# Show listening ports
netstat -tuln
ss -tuln           # Modern replacement
```

### Part 3: Network Analysis

Record the output of:
1. Your local IP address
2. Default gateway
3. DNS servers
4. All active network interfaces
5. System hostname
6. Network routes

### Part 4: Subnet Calculation

Practice subnetting:
```
Class A: 0.0.0.0 - 127.255.255.255
Class B: 128.0.0.0 - 191.255.255.255
Class C: 192.0.0.0 - 223.255.255.255

Exercises:
- Calculate subnet mask for /24 network
- Find broadcast address for 192.168.1.0/24
- Determine number of usable hosts in /25 network
- Convert CIDR notation to dotted decimal
```

### Part 5: Common Ports Reference
```
Port 22   - SSH (Secure Shell)
Port 80   - HTTP (Web)
Port 443  - HTTPS (Secure Web)
Port 53   - DNS
Port 25   - SMTP (Email)
Port 3306 - MySQL Database
Port 5432 - PostgreSQL Database
Port 3389 - RDP (Remote Desktop)
Port 445  - SMB (File Sharing)
```

## Deliverables

### 1. Network Diagram
Create a diagram showing:
- Your network topology
- IP ranges
- Connected devices
- Gateways and routers

### 2. Network Information Document
```markdown
# Network Configuration

## Local Network
- IP Address: [Your IP]
- Subnet Mask: [Mask]
- Network Address: [Network]
- Broadcast: [Broadcast]
- Gateway: [Gateway]

## Interfaces
- Interface Name: [eth0/wlan0/etc]
- MAC Address: [Address]
- Status: [Up/Down]

## Routes
[Show your routing table]

## DNS Servers
[List your DNS servers]
```

### 3. Subnetting Worksheet
Document your subnetting calculations with examples.

### 4. Port Mapping
Create a reference of common ports and services relevant to your testing.

## Troubleshooting

### No internet connectivity
```bash
# Check if interface is up
ip link

# Get IP via DHCP
sudo dhclient eth0

# Check gateway
ip route | grep default
```

### Can't resolve DNS
```bash
# Check DNS config
cat /etc/resolv.conf

# Test DNS directly
nslookup 8.8.8.8
```

### Network interface issues
```bash
# Restart networking
sudo systemctl restart networking

# Or restart specific interface
sudo ip link set eth0 down
sudo ip link set eth0 up
```

## Next Steps
- Proceed to Lab 2: Packet Analysis with Wireshark
- Study more about network protocols
- Practice subnetting calculations

## Resources
- [Cisco Networking Academy](https://www.netacad.com/)
- [Professor Messer - Network+ Videos](https://www.professormesser.com/)
- [Linux Networking Man Pages](https://linux.die.net/man/)

---

**Lab Completed**: [Date]
**Time Spent**: [Hours]
**Difficulty**: Beginner
**Status**: [ ] Not Started [ ] In Progress [ ] Completed
