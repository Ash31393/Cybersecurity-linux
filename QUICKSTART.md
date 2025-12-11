# Quick Start Guide

**Get up and running in 30 minutes.**

## Step 1: Read the Key Documents (10 min)
Start with these in order:
1. [README.md](README.md) - Project overview
2. [PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md) - Detailed vision
3. [ARCHITECTURE.md](docs/ARCHITECTURE.md) - How everything connects

## Step 2: Understand Your Setup (10 min)
Review the hardware and software you have:
- ✓ Windows host with VirtualBox
- ✓ Raspberry Pi 400 (16GB)
- ✓ Flipper Zero with WiFi & video game modules
- ? Optional: External monitor and keyboard

## Step 3: Start Setup Following (10 min)
Begin with Phase 1 of [SETUP_GUIDE.md](docs/SETUP_GUIDE.md):
- [ ] Install VirtualBox
- [ ] Install Git
- [ ] Install VS Code
- [ ] Add recommended extensions

## Step 4: Do Your First Lab (Optional, 20 min)
To test your setup:

```bash
# On Raspberry Pi or Kali VM
bash ~/labs/linux-hardening/setup-linux-basics.sh
```

---

## Decision Tree: What To Do Next?

### If you have a Raspberry Pi setup with network access:
→ Go to [SETUP_GUIDE.md](docs/SETUP_GUIDE.md) **Phase 3**

### If you haven't set up VirtualBox yet:
→ Go to [SETUP_GUIDE.md](docs/SETUP_GUIDE.md) **Phase 1**

### If everything is set up and working:
→ Go to [LEARNING_ROADMAP.md](docs/LEARNING_ROADMAP.md) **Phase 1, Lab 1.1**

### If you want to understand the project first:
→ Read [PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md)

### If you have SSH/VNC questions:
→ Go to [remote-setup/SSH_SETUP.md](remote-setup/SSH_SETUP.md)

---

## Key Documents Map

```
📄 README.md (You are here!)
├── 📂 docs/
│   ├── PROJECT_OVERVIEW.md ← Start here for vision
│   ├── SETUP_GUIDE.md ← Then follow setup
│   ├── ARCHITECTURE.md ← Understand the design
│   ├── LEARNING_ROADMAP.md ← Your learning path
│   └── CODE_STANDARDS.md ← Development rules
├── 📂 labs/
│   ├── 📂 network-security/
│   ├── 📂 web-security/
│   ├── 📂 wireless-security/
│   ├── 📂 hardware-hacking/
│   └── 📂 linux-hardening/
├── 📂 scripts/
│   ├── 📂 python/
│   ├── 📂 bash/
│   └── 📂 go/
├── 📂 remote-setup/
│   ├── SSH_SETUP.md ← Remote access guide
│   └── ssh-config/
└── 📂 projects/
    ├── 📂 project-1-network-pentest/
    ├── 📂 project-2-web-security/
    └── 📂 project-3-custom-tool/
```

---

## Estimated Timeline

| Phase | Duration | Focus | Status |
|-------|----------|-------|--------|
| Setup | 1 week | Environment configuration | 🔧 In Progress |
| Foundations | 1 week | Linux, networking, vim | ⏳ Upcoming |
| Network Security | 2 weeks | Scanning, analysis, vulnerability | ⏳ Upcoming |
| Web Security | 1.5 weeks | OWASP, Burp Suite, exploitation | ⏳ Upcoming |
| Wireless | 1.5 weeks | WiFi, Flipper Zero, RF/NFC | ⏳ Upcoming |
| Linux Hardening | 1 week | System security, hardening | ⏳ Upcoming |
| Capstone | 1 week | Complete projects | ⏳ Upcoming |

**Total**: 4-6 months @ 10-15 hours/week

---

## File Structure Explained

### 📂 docs/
**Documentation** - Read these to understand concepts
- PROJECT_OVERVIEW.md - Big picture
- SETUP_GUIDE.md - Installation steps
- ARCHITECTURE.md - System design
- LEARNING_ROADMAP.md - Your journey
- CODE_STANDARDS.md - How to write code

### 📂 labs/
**Hands-on exercises** - Practice here
- network-security/ - Network testing labs
- web-security/ - Web application testing
- wireless-security/ - WiFi and RF analysis
- hardware-hacking/ - Flipper Zero labs
- linux-hardening/ - System security labs

### 📂 scripts/
**Reusable code** - Tools you'll create
- python/ - Python security scripts
- bash/ - Bash automation scripts
- go/ - Compiled Go tools

### 📂 remote-setup/
**Remote access config** - SSH/VNC setup
- SSH_SETUP.md - How to connect remotely
- ssh-config/ - SSH configuration files
- monitoring/ - Server monitoring

### 📂 projects/
**Capstone work** - Major projects
- project-1-network-pentest/ - Full pentest project
- project-2-web-security/ - Web app audit
- project-3-custom-tool/ - Tool development

---

## Common First Questions

**Q: Where do I start?**  
A: 1) Read PROJECT_OVERVIEW.md, 2) Follow SETUP_GUIDE.md, 3) Start Phase 1 labs

**Q: How long does setup take?**  
A: 2-4 hours depending on your system and downloads

**Q: Do I need everything configured before starting labs?**  
A: At minimum: Windows host + Kali VM (for Phase 1-3) or Raspberry Pi (for all labs)

**Q: Can I work on labs in a different order?**  
A: Not recommended. Foundation labs (1.1-1.4) should be first.

**Q: What if setup fails?**  
A: Check troubleshooting sections in SETUP_GUIDE.md, or see individual lab README files

**Q: Can I use different tools?**  
A: Yes, but follow the standards in CODE_STANDARDS.md and document your choices

---

## Quick Reference: Command Checklists

### Windows Setup Commands
```powershell
# Check if software is installed
wsl --version
git --version
virtualbox --version

# Clone this project
git clone <your-repo-url>
cd Cybersecurity-linux
```

### Raspberry Pi Setup Commands
```bash
# Check connectivity
ping google.com

# Get your IP
ip addr show

# Enable SSH
sudo systemctl enable ssh
sudo systemctl start ssh

# Show available disk space
df -h
```

### First Lab Setup
```bash
# Navigate to labs
cd ~/Cybersecurity-linux/labs/linux-hardening

# Run setup script
bash setup-linux-basics.sh

# Follow instructions in LAB_INSTRUCTIONS.md
```

---

## Critical Success Factors

✅ **Complete setup before starting labs** - Saves troubleshooting time later

✅ **Read documentation** - Each section explains the "why"

✅ **Take breaks** - 25 min focus, 5 min break rhythm works best

✅ **Document your work** - Screenshot findings, save logs

✅ **Commit regularly to Git** - Builds good development habits

✅ **Review CODE_STANDARDS.md** - Maintains consistency across your work

✅ **Don't skip foundations** - Phase 1 knowledge is essential

✅ **Practice vim/neovim** - You'll use it for remote work

---

## Need Help?

### For Setup Issues
→ See SETUP_GUIDE.md troubleshooting section

### For Lab Questions
→ Check the lab's README.md file

### For Code Questions
→ Review CODE_STANDARDS.md

### For Architecture Questions
→ Read ARCHITECTURE.md

### For Learning Direction
→ Follow LEARNING_ROADMAP.md

---

## Your First Actions (Do These Now)

1. **Read** [PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md) - 20 minutes
2. **Bookmark** [SETUP_GUIDE.md](docs/SETUP_GUIDE.md) - You'll reference it constantly
3. **Review** [ARCHITECTURE.md](docs/ARCHITECTURE.md) - 15 minutes
4. **Understand** [LEARNING_ROADMAP.md](docs/LEARNING_ROADMAP.md) - 30 minutes
5. **Study** [CODE_STANDARDS.md](docs/CODE_STANDARDS.md) - Before writing code
6. **Start** Phase 1 of SETUP_GUIDE.md - Download VirtualBox
7. **Practice** First lab when ready - See LEARNING_ROADMAP.md Phase 1, Lab 1.4

---

## Progress Tracking

Track your completion:

```markdown
# My Progress

- [ ] Read all core documentation
- [ ] Complete VirtualBox setup
- [ ] Configure Raspberry Pi
- [ ] SSH into Raspberry Pi successfully
- [ ] Complete Lab 1.1: Linux Command Line
- [ ] Complete Lab 1.2: Networking
- [ ] Complete Lab 1.3: Kali Linux
- [ ] Complete Lab 1.4: Vim Essentials
- [ ] Begin Phase 2 (Network Security)
```

---

## Motivation

Remember why you started:
- 🎯 **Master cybersecurity** across multiple domains
- 💻 **Use professional tools** like real security engineers
- 🚀 **Build practical skills** with hands-on experience
- 📚 **Create a portfolio** of completed projects
- 🔐 **Protect yourself and others** with security knowledge

**You've got this. Start with one lab, complete it, then move to the next.**

---

Last Updated: December 2024  
Version: 1.0  
Ready to Begin: ✅ Yes
