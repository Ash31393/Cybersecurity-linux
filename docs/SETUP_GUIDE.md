# Comprehensive Setup Guide

## Phase 1: Windows Host Setup

### 1.1 Install VirtualBox
- Download from: https://www.virtualbox.org/wiki/Downloads
- Choose Windows hosts version
- Install with default settings
- Allocate 4-6 GB RAM for VMs minimum

### 1.2 Install Git
- Download from: https://git-scm.com/download/win
- Use default options
- Verify: `git --version`

### 1.3 Install VS Code
- Download from: https://code.visualstudio.com/
- Install with recommended extensions:
  - **Remote - SSH** (ms-vscode-remote.remote-ssh)
  - **Remote - SSH: Editing Configuration Files** (ms-vscode-remote.remote-ssh-edit)
  - **Prettier - Code formatter** (esbenp.prettier-vscode)
  - **Pylance** (ms-python.vscode-pylance)
  - **Python** (ms-python.python)
  - **Bash IDE** (mads-hartmann.bash-ide-vscode)
  - **Thunder Client** (rangav.vscode-thunder-client) - Alternative to Postman

### 1.4 Install PowerShell 7 (Optional but Recommended)
- Download from: https://github.com/PowerShell/PowerShell
- Install latest stable version
- Verify: `pwsh --version`

---

## Phase 2: Create Kali Linux VirtualBox VM

### 2.1 Download Kali Linux
- Go to: https://www.kali.org/get-kali/
- Download **Kali Linux VirtualBox** image (pre-configured)
- SHA256 verify the download

### 2.2 Import into VirtualBox
1. Open VirtualBox
2. Machine → Add
3. Select downloaded Kali `.ova` file
4. Configure:
   - RAM: 4096 MB (4 GB) minimum
   - CPU cores: 2-4
   - Disk: 40+ GB
5. Network: Bridge Adapter (for network access)

### 2.3 First Boot Configuration
```bash
# Default credentials
Username: kali
Password: kali

# Update system
sudo apt update && sudo apt upgrade -y

# Install additional tools
sudo apt install -y \
  python3-pip \
  git \
  vim \
  neovim \
  curl \
  wget \
  build-essential \
  net-tools

# Configure SSH
sudo systemctl enable ssh
sudo systemctl start ssh
```

### 2.4 Create Snapshot
1. In VirtualBox: Machine → Take Snapshot
2. Name: "Fresh Install - Before Labs"
3. This allows you to revert changes anytime

---

## Phase 3: Raspberry Pi 400 Setup

### 3.1 Prepare MicroSD Card
**On Windows Host:**
1. Download Kali Linux ARM image: https://www.kali.org/get-kali/
   - Search for Raspberry Pi 400 (ARM64)
2. Download balenaEtcher: https://www.balena.io/etcher/
3. Write image to 16GB microSD card:
   - Insert card into USB reader
   - Open balenaEtcher
   - Select Kali image → Select drive → Flash
   - Takes ~10-15 minutes

### 3.2 First Boot (Connected to Monitor)
1. Insert microSD into Raspberry Pi 400
2. Connect keyboard (built-in)
3. Connect to external monitor via micro-HDMI
4. Power on
5. Wait for desktop

### 3.3 Initial Configuration
```bash
# Login
Username: kali
Password: kali

# Network setup (if not automatic)
ip link show                    # Check interfaces
sudo iwconfig                   # WiFi info
sudo nmtui                      # Network manager TUI

# Get IP address
ip addr show

# Update system
sudo apt update && sudo apt upgrade -y

# Install essential tools
sudo apt install -y \
  openssh-server \
  openssh-client \
  vim \
  neovim \
  python3-pip \
  vnc-server \
  xvfb

# Enable SSH
sudo systemctl enable ssh
sudo systemctl start ssh

# Configure VNC (for remote desktop)
vncserver :1 -geometry 1920x1080 -depth 24
```

### 3.4 Create SSH Key (For Passwordless Access)

**On Windows Host (PowerShell):**
```powershell
# Generate SSH key if you don't have one
ssh-keygen -t ed25519 -f "$env:USERPROFILE\.ssh\id_ed25519"

# Copy public key to Raspberry Pi
type $env:USERPROFILE\.ssh\id_ed25519.pub | ssh kali@<pi-ip> "cat >> ~/.ssh/authorized_keys"
```

**On Raspberry Pi (or via SSH):**
```bash
# Create .ssh directory
mkdir -p ~/.ssh
chmod 700 ~/.ssh

# Add your public key (already done above, verify:)
cat ~/.ssh/authorized_keys
```

### 3.5 Configure SSH on Windows
Create `C:\Users\<YourUsername>\.ssh\config`:
```
Host raspberry-pi
    HostName <pi-ip-address>
    User kali
    IdentityFile ~/.ssh/id_ed25519
    Port 22
```

Now connect with: `ssh raspberry-pi`

---

## Phase 4: Flipper Zero Setup

### 4.1 Prerequisites
- Flipper Zero device
- USB-A to USB-C cable
- WiFi module (you mentioned you have it)
- Video game cartridge module
- Micro SD card for Flipper (64GB max recommended)

### 4.2 Firmware Installation
1. Download latest firmware: https://github.com/flipperdevices/flipperzero-firmware
2. Download qFlipper: https://flipperzero.one/update
3. Connect Flipper Zero via USB
4. Open qFlipper
5. Click "Install Release" and select latest firmware

### 4.3 Setup Official Modules
1. WiFi Module: Insert into Flipper's GPIO port (requires soldering or official connector)
2. Video Game Module: Insert into bottom cartridge slot
3. Restart Flipper Zero

### 4.4 Connect to Raspberry Pi
```bash
# On Raspberry Pi, install Flipper Zero CLI
git clone https://github.com/flipperdevices/flipperzero-hardware.git
cd flipperzero-hardware

# Install USB tools
sudo apt install -y libusb-1.0-0-dev udev

# Add udev rules for USB access
sudo cp etc/udev/rules.d/49-flipperzero.rules /etc/udev/rules.d/
sudo udevadm control --reload-rules
sudo udevadm trigger
```

### 4.5 Flipper Zero Custom Firmware (Optional)
For more advanced features, consider:
- **Unleashed Firmware**: Enhanced features
- **RogueMaster**: Community maintained
- **Official**: Most stable

Setup instructions for each at their respective GitHub repos.

---

## Phase 5: Remote Access Setup

### 5.1 SSH Configuration

**Test SSH from Windows:**
```powershell
# Test connection
ssh raspberry-pi

# If successful, you should see:
kali@raspberrypi ~$
```

### 5.2 VS Code Remote SSH Setup

1. In VS Code, install **Remote - SSH** extension
2. Open command palette: Ctrl+Shift+P
3. Type: "Remote-SSH: Connect to Host..."
4. Select: `raspberry-pi`
5. Open folder: `/home/kali/`
6. VS Code now works directly on Raspberry Pi!

### 5.3 VNC Setup (Alternative for Desktop)

**On Raspberry Pi:**
```bash
# Install VNC server
sudo apt install -y tigervnc-standalone-server

# Start VNC
vncserver :1 -geometry 1920x1080 -depth 24 -localhost

# Or with password
vncserver :1 -geometry 1920x1080 -depth 24 -passwd
```

**On Windows:**
1. Download VNC Viewer: https://www.realvnc.com/en/connect/download/viewer/
2. Connect to: `<pi-ip>:5901`
3. Enter password when prompted

---

## Phase 6: Development Environment

### 6.1 Configure Git (Windows)
```powershell
git config --global user.name "Your Name"
git config --global user.email "your.email@example.com"

# Configure line endings for Windows
git config --global core.autocrlf true
```

### 6.2 Initialize Project Repository
```powershell
cd c:\Users\Ashin\Cybersecurity-linux

git init
git add .
git commit -m "Initial project setup with documentation"

# Create GitHub repo and push
# (You'll do this manually on GitHub.com)
```

### 6.3 Setup Pre-commit Hooks (Optional but Recommended)
```bash
# Install pre-commit tool (on host or Raspberry Pi)
pip install pre-commit

# Create .pre-commit-config.yaml in project root
# (Template provided below)

pre-commit install
```

**`.pre-commit-config.yaml`:**
```yaml
repos:
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.4.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-added-large-files
      - id: check-json
      - id: check-merge-conflict

  - repo: https://github.com/psf/black
    rev: 23.1.0
    hooks:
      - id: black
        language_version: python3

  - repo: https://github.com/PyCQA/flake8
    rev: 6.0.0
    hooks:
      - id: flake8

  - repo: https://github.com/koalaman/shellcheck-py
    rev: v0.9.0.2
    hooks:
      - id: shellcheck
```

---

## Phase 7: Verify Everything Works

### 7.1 Checklist
- [ ] VirtualBox running with Kali VM
- [ ] Raspberry Pi connected and SSH accessible
- [ ] VS Code can remote SSH into Raspberry Pi
- [ ] Flipper Zero connected and firmware updated
- [ ] Git initialized with first commit
- [ ] All documentation files created

### 7.2 Test Commands

**From Windows PowerShell:**
```powershell
# Test Kali VM (if running)
# You'll need to open VirtualBox and start it first

# Test Raspberry Pi SSH
ssh raspberry-pi "uname -a"

# Should output: Linux raspberrypi 5.x.x-rpi #x ... aarch64
```

**From VS Code:**
1. Ctrl+Shift+P → "Remote-SSH: Connect to Host..."
2. Select raspberry-pi
3. Should open new window connected to Pi

---

## Phase 8: Troubleshooting

### SSH Connection Refused
```powershell
# Verify Raspberry Pi is on network
ping <pi-ip>

# Check SSH is running (on Pi via monitor)
sudo systemctl status ssh

# Restart SSH
sudo systemctl restart ssh
```

### VirtualBox Network Issues
- Settings → Network → Adapter 1: Bridged Adapter
- Restart VM
- Verify IP: `ip addr` in VM

### Flipper Zero USB Not Recognized
- Try different USB port
- Reinstall CH340 drivers (Windows)
- Check udev rules (Linux)

### VNC Connection Timeout
- Verify VNC server running: `vncserver -list`
- Check firewall not blocking port 5901
- Verify IP address correct

---

## Next Steps After Setup

1. **Create GitHub Repository**: Push your project
2. **Start First Lab**: See `docs/LEARNING_ROADMAP.md`
3. **Configure Code Review**: Setup branch protection rules
4. **Document Environment**: Keep setup notes for reproducibility

---

**Last Updated**: December 2024
**Status**: Setup Guide v1.0
