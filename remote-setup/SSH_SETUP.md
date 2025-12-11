# Remote SSH Configuration Setup Guide

## Quick Start: Accessing Raspberry Pi Remotely

### Windows Host Setup

#### Step 1: Generate SSH Key (If you haven't already)
```powershell
# Open PowerShell and create .ssh directory
mkdir -Path "$env:USERPROFILE\.ssh" -Force

# Generate key (you can press Enter to use defaults)
ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\id_ed25519"
# or RSA if you prefer broader compatibility:
ssh-keygen -t rsa -b 4096 -f "$env:USERPROFILE\.ssh\id_rsa"
```

#### Step 2: Configure SSH Config File

Create file: `C:\Users\<YourUsername>\.ssh\config`

Content:
```
Host raspberry-pi
    HostName <pi-ip-address>
    User kali
    IdentityFile ~/.ssh/id_ed25519
    Port 22
    StrictHostKeyChecking no
    AddKeysToAgent yes

Host rpi-dev
    HostName <pi-ip-address>
    User kali
    IdentityFile ~/.ssh/id_ed25519
    Port 22
    RemoteCommand cd ~/projects/cybersecurity-linux && zsh
    RequestTTY yes

Host rpi-vscode
    HostName <pi-ip-address>
    User kali
    IdentityFile ~/.ssh/id_ed25519
    Port 22
    IdentitiesOnly yes
```

Replace `<pi-ip-address>` with your Raspberry Pi's actual IP address.

#### Step 3: Copy Public Key to Raspberry Pi

**Option A: If you have monitor access:**
```bash
# On Raspberry Pi terminal
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# Paste your public key here (from Windows):
nano ~/.ssh/authorized_keys

# Add contents of: C:\Users\<YourUsername>\.ssh\id_ed25519.pub
# Press Ctrl+X, then Y to save

chmod 600 ~/.ssh/authorized_keys
```

**Option B: Using ssh-copy-id (if available):**
```powershell
# From Windows PowerShell
ssh-copy-id -i "$env:USERPROFILE\.ssh\id_ed25519.pub" kali@<pi-ip>
```

### Test Connection

```powershell
# Simple test
ssh raspberry-pi

# Should show: kali@raspberrypi:~$

# Run command and return
ssh raspberry-pi "uname -a"

# Should output system info without entering shell
```

---

## VS Code Remote SSH Setup

### Install Extension
1. Open VS Code
2. Extensions (Ctrl+Shift+X)
3. Search: "Remote - SSH"
4. Install ms-vscode-remote.remote-ssh

### Connect to Raspberry Pi

1. Ctrl+Shift+P
2. Type: "Remote-SSH: Connect to Host..."
3. Select: `raspberry-pi` (from your config)
4. Wait for connection (first time is slower)
5. Trust the host when prompted
6. File → Open Folder → `/home/kali/`
7. You're now editing on the Pi!

### Recommended Extensions for Remote

Install in remote window (not local VS Code):
- Python
- Pylance
- Bash IDE
- Prettier (for formatting)
- GitLens

### Using Remote Terminal in VS Code

1. Ctrl+` (backtick) to open terminal
2. Terminal is already SSH'd into Pi
3. Run commands directly

---

## VNC Remote Desktop Setup (Alternative)

If you prefer graphical remote desktop:

### On Raspberry Pi:

```bash
# Install VNC server
sudo apt install -y tigervnc-standalone-server

# Start VNC with display :1
vncserver :1 -geometry 1920x1080 -depth 24

# You'll be prompted for password
# Set a 6-8 character password

# To start VNC with specific settings:
vncserver :1 \
  -geometry 1920x1080 \
  -depth 24 \
  -dpi 96 \
  -localhost no

# To see running servers:
vncserver -list

# To kill a VNC session:
vncserver -kill :1
```

### Make VNC Start on Boot:

```bash
# Edit VNC startup configuration
mkdir -p ~/.vnc
nano ~/.vnc/xstartup
```

Content:
```bash
#!/bin/bash
xrdb $HOME/.Xresources
startxfce4 &
```

Make executable:
```bash
chmod +x ~/.vnc/xstartup
```

### On Windows: Connect with VNC Viewer

1. Download VNC Viewer: https://www.realvnc.com/download/viewer/
2. Connect to: `<pi-ip>:5901` (5900 + display number 1)
3. Enter password when prompted

---

## Advanced SSH Configuration

### SSH Tunneling (Port Forwarding)

Forward local port to remote service:

```powershell
# Port forwarding syntax
ssh -L <local-port>:localhost:<remote-port> raspberry-pi

# Example: Access Kali web service on Pi
ssh -L 8080:localhost:8080 raspberry-pi

# Then visit: http://localhost:8080
```

### SOCKS Proxy (Tunnel all traffic)

```powershell
# Create SOCKS proxy
ssh -D 1080 raspberry-pi

# Configure browser to use SOCKS proxy at 127.0.0.1:1080
# (Useful for securely browsing from Pi)
```

### X11 Forwarding (Remote GUI apps)

```bash
# On Raspberry Pi, enable X11
sudo nano /etc/ssh/sshd_config

# Uncomment:
# X11Forwarding yes
# X11UseLocalhost yes

sudo systemctl restart ssh
```

Connect with X11:
```powershell
ssh -X raspberry-pi

# Run GUI app remotely, see on Windows
wireshark
burpsuite
```

### Keep Connection Alive

Add to your SSH config:
```
Host *
    ServerAliveInterval 60
    ServerAliveCountMax 10
    TCPKeepAlive yes
```

---

## SSH Security Best Practices

### 1. Disable Password Authentication
On Raspberry Pi:
```bash
sudo nano /etc/ssh/sshd_config

# Change these lines:
PasswordAuthentication no
PubkeyAuthentication yes
PermitRootLogin no
AllowUsers kali

sudo systemctl restart ssh
```

### 2. Change Default SSH Port
```bash
# Edit config
sudo nano /etc/ssh/sshd_config

# Change line:
# Port 2222

sudo systemctl restart ssh

# Update your Windows config:
# Host raspberry-pi
#     Port 2222
```

### 3. SSH Key Permissions (Important!)

```bash
# On Raspberry Pi
chmod 700 ~/.ssh
chmod 600 ~/.ssh/authorized_keys
chmod 600 ~/.ssh/id_ed25519 (if you have private key)

# On Windows
icacls "$env:USERPROFILE\.ssh\id_ed25519" /inheritance:r /grant:r "$env:USERNAME`:`(F`)"
```

### 4. SSH Agent (For multiple keys)

```powershell
# On Windows, SSH agent runs by default now
# Verify it's running:
Get-Service ssh-agent

# If not started:
Start-Service ssh-agent

# Add your key:
ssh-add "$env:USERPROFILE\.ssh\id_ed25519"

# List loaded keys:
ssh-add -L
```

---

## Troubleshooting SSH

### Connection Refused
```powershell
# Check SSH is running on Pi
ssh raspberry-pi "sudo systemctl status ssh"

# Restart SSH on Pi
ssh raspberry-pi "sudo systemctl restart ssh"

# Or manually on Pi with monitor:
sudo systemctl restart ssh
```

### Permission Denied (publickey)
```bash
# On Pi, check authorized_keys
cat ~/.ssh/authorized_keys

# Verify correct permissions
ls -la ~/.ssh/
# Should show: drwx------ 2 kali kali

# Check if your public key is in there
cat ~/.ssh/id_ed25519.pub | ssh raspberry-pi "cat >> ~/.ssh/authorized_keys"
```

### Timeout/Network Issues
```powershell
# Test network connectivity first
ping <pi-ip>

# Verbose SSH to see what's happening
ssh -v raspberry-pi

# Very verbose:
ssh -vvv raspberry-pi
```

### Too Many Authentication Failures
```powershell
# SSH config issue - specify key explicitly
ssh -i "$env:USERPROFILE\.ssh\id_ed25519" kali@<pi-ip>

# Or configure SSH properly (see config file section above)
```

---

## Workflows

### Daily Development Flow

```powershell
# Open VS Code
code

# Remote-SSH: Connect to Host → raspberry-pi

# Now you can:
# - Edit files directly on Pi
# - Run terminal commands
# - Commit to Git
# - All while working from Windows
```

### Running Commands on Pi from Windows

```powershell
# Single command
ssh raspberry-pi "cd ~/projects && ls -la"

# Multiple commands
ssh raspberry-pi "cd ~/labs && python3 scan.py --help"

# With parameters
ssh raspberry-pi "echo '$env:USERNAME is connecting'"
```

### File Transfer (SCP)

```powershell
# Copy file to Pi
scp local-file.txt kali@<pi-ip>:/home/kali/

# Copy from Pi to Windows
scp kali@<pi-ip>:/home/kali/remote-file.txt .

# Copy entire directory
scp -r ./scripts kali@<pi-ip>:/home/kali/
```

---

## SSH Aliases (Quick Access)

Add to `~/.ssh/config`:

```
# Quick access aliases
Host pi
    HostName <pi-ip>
    User kali
    IdentityFile ~/.ssh/id_ed25519

Host pi-work
    HostName <pi-ip>
    User kali
    IdentityFile ~/.ssh/id_ed25519
    RemoteCommand cd ~/projects && zsh
    RequestTTY yes

Host pi-monitor
    HostName <pi-ip>
    User kali
    IdentityFile ~/.ssh/id_ed25519
    LocalForward 8080 localhost:8080
```

Then quick access:
```powershell
ssh pi
ssh pi-work
ssh pi-monitor
```

---

**Last Updated**: December 2024
**Version**: 1.0

See also:
- [SETUP_GUIDE.md](../SETUP_GUIDE.md) - Full hardware setup
- [CODE_STANDARDS.md](../CODE_STANDARDS.md) - Development standards
