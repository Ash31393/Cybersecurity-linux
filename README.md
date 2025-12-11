# Cybersecurity & Linux Mastery Project

A comprehensive hands-on learning project combining **penetration testing**, **network security**, **hardware hacking**, and **Linux system administration**.

## 🎯 Project Goal

Build deep practical cybersecurity skills across multiple domains using:
- **Kali Linux** - Penetration testing framework
- **Flipper Zero** - RF/NFC hacking and analysis
- **Raspberry Pi 400** - Physical hardware platform with remote access
- **VirtualBox** - Safe isolated testing environments
- **Professional Development Tools** - VS Code, Vim/Neovim, Git, code reviews

## 📚 What You'll Learn

1. **Network Security** - Traffic analysis, vulnerability assessment, exploitation
2. **Wireless Security** - WiFi hacking, RF analysis with Flipper Zero
3. **System Hardening** - Linux kernel hardening, firewall configuration
4. **Scripting & Automation** - Python, Bash, Go for security tools
5. **Hardware Security** - NFC/RFID attacks, firmware analysis
6. **DevSecOps** - Secure coding, CI/CD integration, code auditing

## 🔧 Hardware Setup

- **Raspberry Pi 400** (16GB) - Primary hacking platform with remote SSH/VNC access
- **Flipper Zero** - RF/NFC analysis with video game & WiFi modules
- **External Monitor** - Via micro-HDMI adapter
- **Host Machine** - Windows running VirtualBox for Kali VM
- **Network Setup** - All devices networked for remote operations

## 📦 Core Tools

- **Kali Linux** - Complete penetration testing suite
- **VirtualBox** - Virtual machine isolation
- **Metasploit** - Exploitation framework
- **Wireshark** - Network packet analysis
- **Burp Suite Community** - Web vulnerability scanning
- **Aircrack-ng** - WiFi security auditing
- **Flipper Zero CLI** - Hardware control and analysis

## 📋 Project Structure

```
cybersecurity-linux/
├── docs/                    # Documentation and guides
│   ├── PROJECT_OVERVIEW.md
│   ├── ARCHITECTURE.md
│   └── LEARNING_ROADMAP.md
├── labs/                    # Hands-on labs and exercises
│   ├── network-security/
│   ├── web-security/
│   ├── wireless-security/
│   ├── hardware-hacking/
│   └── linux-hardening/
├── scripts/                 # Security automation scripts
│   ├── python/
│   ├── bash/
│   └── go/
├── tools/                   # Custom tool development
│   ├── scanners/
│   ├── exploits/
│   └── analysis/
├── remote-setup/            # Raspberry Pi & remote configs
│   ├── ssh-config/
│   ├── deployment/
│   └── monitoring/
├── projects/                # Capstone projects
│   ├── project-1/
│   ├── project-2/
│   └── project-3/
└── .github/workflows/       # CI/CD for code quality
```

## 🚀 Getting Started

1. **Start with**: [docs/SETUP_GUIDE.md](docs/SETUP_GUIDE.md) - Hardware and environment setup
2. **Understand**: [docs/ARCHITECTURE.md](docs/ARCHITECTURE.md) - System design overview
3. **Learn**: [docs/LEARNING_ROADMAP.md](docs/LEARNING_ROADMAP.md) - Structured learning path
4. **Practice**: `labs/` - Hands-on exercises, start with network security
5. **Build**: `scripts/` - Create your first automation script

## 🔐 Best Practices Enforced

- ✅ **Git Workflow** - Feature branches, meaningful commits, protected main
- ✅ **Code Quality** - Prettier, ESLint, Black (Python), ShellCheck
- ✅ **Code Review** - PR reviews required before merge
- ✅ **Documentation** - Every tool and lab documented with examples
- ✅ **Isolation** - VirtualBox for sandboxed testing
- ✅ **Licensing** - Legal tools only, no unauthorized access

## 📖 Documentation

| Document | Purpose |
|----------|---------|
| [PROJECT_OVERVIEW.md](docs/PROJECT_OVERVIEW.md) | Detailed project vision and scope |
| [ARCHITECTURE.md](docs/ARCHITECTURE.md) | System design and component interaction |
| [SETUP_GUIDE.md](docs/SETUP_GUIDE.md) | Hardware and software installation |
| [LEARNING_ROADMAP.md](docs/LEARNING_ROADMAP.md) | Progression from basics to advanced |
| [REMOTE_ACCESS.md](docs/REMOTE_ACCESS.md) | SSH/VNC setup for Raspberry Pi |

## 💻 Development Environment

- **Editor**: VS Code with security-focused extensions
- **Terminal**: PowerShell (Windows), Bash (Linux), Zsh (Optional)
- **Version Control**: Git with pre-commit hooks
- **Shell**: Vim/Neovim for remote work
- **Linting**: Prettier, Black, ShellCheck
- **CI/CD**: GitHub Actions for automated checks

## 📊 Progress Tracking

Track your learning milestones:
- [ ] Environment setup complete
- [ ] First lab completed (Network basics)
- [ ] Flipper Zero configured and tested
- [ ] First custom script working
- [ ] First project milestone achieved
- [ ] Code review process established

## 🤝 Contributing to Your Own Project

When adding labs, scripts, or projects:
1. Create feature branch: `git checkout -b feature/new-lab-name`
2. Follow code standards (see [docs/CODE_STANDARDS.md](docs/CODE_STANDARDS.md))
3. Test thoroughly in isolated VirtualBox environment
4. Write clear documentation with examples
5. Submit for self-review before merging to main

## ⚠️ Legal & Ethical Disclaimer

This project is for **authorized penetration testing and educational purposes only**.
- Only test systems you own or have explicit written permission to test
- Follow all applicable laws and regulations
- Use only on your own network or authorized lab environments
- Flipper Zero should only be used on hardware you own or have permission to test

## 📝 License

Educational project - follow tool-specific licenses (Kali, Metasploit, etc.)

---

**Last Updated**: December 2024
**Status**: 🚀 Project Initialization Phase
