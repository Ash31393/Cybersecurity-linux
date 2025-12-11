# Code Standards & Best Practices

## Project-Wide Standards

### 1. Code Style and Formatting

#### Python
- **Formatter**: Black
- **Linter**: Pylance + Flake8
- **Type Hints**: Required for all functions
- **Docstrings**: Google style

**Example**:
```python
"""Module for network scanning utilities."""

from typing import List, Dict
import socket

def scan_port(host: str, port: int) -> bool:
    """
    Scan if a port is open on a target host.
    
    Args:
        host: Target hostname or IP address
        port: Port number to scan (1-65535)
    
    Returns:
        True if port is open, False otherwise
        
    Raises:
        ValueError: If port is out of valid range
    """
    if not 1 <= port <= 65535:
        raise ValueError(f"Port must be 1-65535, got {port}")
    
    try:
        sock = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
        result = sock.connect_ex((host, port))
        return result == 0
    finally:
        sock.close()
```

#### Bash
- **Style**: Google Shell Style Guide
- **Linter**: ShellCheck
- **Shebang**: `#!/bin/bash` (always)

**Example**:
```bash
#!/bin/bash
# Script to monitor system security

set -euo pipefail

readonly SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
readonly LOG_FILE="/var/log/security-monitor.log"

main() {
    echo "Starting security monitoring..." | tee -a "$LOG_FILE"
    
    # Check for rootkits
    if command -v rkhunter &> /dev/null; then
        rkhunter --check --skip-warnings
    fi
}

main "$@"
```

#### Go
- **Formatter**: gofmt (automatic)
- **Linter**: golangci-lint
- **Package Structure**: Standard Go project layout

### 2. Git Workflow

#### Branch Naming
- `main` - Production-ready code
- `develop` - Integration branch
- `feature/description` - New features
- `bugfix/description` - Bug fixes
- `docs/description` - Documentation updates
- `refactor/description` - Code improvements

#### Commit Messages
Follow conventional commits:
```
<type>(<scope>): <subject>

<body>

<footer>
```

**Types**:
- `feat`: New feature
- `fix`: Bug fix
- `docs`: Documentation
- `style`: Code style (no logic change)
- `refactor`: Code restructuring
- `perf`: Performance improvement
- `test`: Test additions/changes
- `chore`: Build, dependencies, etc.

**Examples**:
```
feat(lab-scanner): add port scanning to network enumeration

Implement concurrent port scanning with configurable timeout
and output formats (JSON, CSV, text).

Closes #42

---

fix(authentication): correct SSH key permission check

SSH connection failing due to incorrect permission validation.
Changed from 0600 to 0700 for .ssh directory.

Fixes #38
```

#### Pull Request Process
1. Create feature branch from `develop`
2. Commit regularly with clear messages
3. Push branch
4. Create PR with description of changes
5. Self-review: Check for code quality, comments, tests
6. One other review (peer if available, or re-review yourself)
7. Ensure CI/CD passes (linting, tests)
8. Squash commits if appropriate
9. Merge to develop
10. Delete feature branch

### 3. File Organization

#### Python Projects
```
scripts/python/
├── module_name/
│   ├── __init__.py
│   ├── core.py
│   ├── utils.py
│   └── config.py
├── tests/
│   ├── __init__.py
│   └── test_core.py
├── requirements.txt
└── README.md
```

#### Bash Projects
```
scripts/bash/
├── security-scan.sh
├── lib/
│   ├── common.sh
│   └── network.sh
├── config/
│   └── scan.conf
└── README.md
```

#### Lab Structure
```
labs/[domain]/[lab-number]-[name]/
├── README.md                    # Lab overview
├── instructions.md              # Step-by-step guide
├── setup-environment.sh          # Setup automation
├── evidence/                     # Screenshots, logs
│   └── finding-1.png
├── scripts/                      # Lab-specific scripts
│   └── exploit.py
└── lab-report.md               # Findings and analysis
```

### 4. Documentation Standards

#### README.md in Each Directory
Must include:
- What the directory contains
- How to use the files
- Prerequisites/dependencies
- Example usage
- Troubleshooting tips

#### Lab Reports
Must include:
- **Objective**: What was tested
- **Methodology**: How it was tested
- **Findings**: What was discovered
- **Evidence**: Screenshots and logs
- **Impact**: Security implications
- **Remediation**: How to fix issues
- **Conclusion**: Summary of results

**Example Structure**:
```markdown
# Lab Report: SQL Injection Vulnerability Testing

## Objective
Demonstrate SQL injection vulnerability in DVWA application
and explain exploitation techniques.

## Methodology
- Setup DVWA in isolated lab environment
- Identify injection points
- Craft payloads
- Execute exploitation
- Document results

## Findings

### Finding 1: Direct SQL Injection
**Severity**: HIGH
**Location**: /vulnerabilities/sqli/?id=
**Description**: User input not sanitized...

**Evidence**:
[Screenshot of injection result]

## Remediation
Use prepared statements:
```php
$query = $mysqli->prepare("SELECT * FROM users WHERE id = ?");
$query->bind_param("i", $_GET['id']);
$query->execute();
```

## Conclusion
Successfully demonstrated SQL injection vulnerability...
```

### 5. Code Review Checklist

Before committing, verify:
- [ ] Code follows project style guide
- [ ] All type hints present (Python)
- [ ] No hardcoded credentials or sensitive data
- [ ] Comments explain "why", not "what"
- [ ] No debug prints or console.logs left
- [ ] Error handling implemented
- [ ] Security considerations documented
- [ ] No unnecessary dependencies added
- [ ] Tests pass locally
- [ ] Documentation updated

### 6. Security in Code

#### Never Commit
- Passwords, API keys, tokens
- SSH private keys
- Database credentials
- Sensitive configuration
- Personal identification data

#### Use Instead
- Environment variables
- `.env` files (gitignored)
- Vault/secret managers
- Configuration files outside repo

**Example `.env.example`** (commit this, not `.env`):
```bash
# Database configuration
DB_HOST=localhost
DB_USER=postgres
DB_PASSWORD=CHANGE_ME
DB_NAME=security_db

# API Keys
API_KEY_SHODAN=
API_KEY_ABUSEIPDB=

# Logging
LOG_LEVEL=INFO
```

**.gitignore** should include:
```
.env
*.key
*.pem
secrets/
sensitive/
```

### 7. Testing Standards

#### Python Unit Tests
```python
import unittest
from security_tools.scanner import PortScanner

class TestPortScanner(unittest.TestCase):
    def setUp(self):
        self.scanner = PortScanner("127.0.0.1")
    
    def test_valid_port_range(self):
        """Test scanning valid port range"""
        results = self.scanner.scan(80, 443)
        self.assertIsInstance(results, list)
    
    def test_invalid_port_raises_error(self):
        """Test that invalid ports raise ValueError"""
        with self.assertRaises(ValueError):
            self.scanner.scan(0, 100)
    
    def tearDown(self):
        self.scanner.close()

if __name__ == '__main__':
    unittest.main()
```

Run tests:
```bash
python -m pytest tests/ -v
# or
python -m unittest discover
```

#### Bash Testing
```bash
#!/bin/bash
# tests/test-scanner.sh

test_port_is_open() {
    local port=22
    if check_port_open "localhost" "$port"; then
        echo "✓ Port 22 is open"
        return 0
    else
        echo "✗ Port 22 check failed"
        return 1
    fi
}

test_invalid_ip() {
    if check_port_open "invalid.ip" 22 2>/dev/null; then
        echo "✗ Should reject invalid IP"
        return 1
    else
        echo "✓ Correctly rejected invalid IP"
        return 0
    fi
}

# Run all tests
test_port_is_open
test_invalid_ip
```

### 8. Documentation Standards

#### Inline Comments
```python
# Good: Explains WHY
# Using timeout of 5s to avoid hanging on unresponsive hosts
socket.settimeout(5)

# Bad: Explains WHAT (obvious)
# Set timeout to 5
socket.settimeout(5)
```

#### Function Documentation
```python
def scan_network(cidr: str, ports: List[int]) -> Dict[str, List[int]]:
    """
    Scan network for open ports on target hosts.
    
    Args:
        cidr: Network in CIDR notation (e.g., "192.168.1.0/24")
        ports: List of ports to scan
    
    Returns:
        Dictionary mapping IP addresses to list of open ports
        
    Raises:
        ValueError: If CIDR notation is invalid
        TimeoutError: If scan takes longer than timeout
        
    Example:
        >>> results = scan_network("192.168.1.0/24", [22, 80, 443])
        >>> print(results)
        {'192.168.1.10': [22, 80], '192.168.1.20': [22]}
    """
```

### 9. Performance Considerations

#### Logging
```python
import logging

logger = logging.getLogger(__name__)

# Set appropriate level
logger.setLevel(logging.INFO)

# Use appropriate levels
logger.debug("Detailed diagnostic info")
logger.info("Confirmation that things are working")
logger.warning("Warning: potential issue")
logger.error("Error: serious problem")
```

#### Network Operations
```python
# Use timeouts
socket.settimeout(5)

# Use connection pools for multiple operations
# Don't create new socket for each request

# Handle exceptions gracefully
try:
    response = requests.get(url, timeout=5)
except requests.Timeout:
    logger.error(f"Timeout connecting to {url}")
except requests.ConnectionError:
    logger.error(f"Connection failed to {url}")
```

### 10. Dependency Management

#### Python
```
# requirements.txt
requests==2.28.1
scapy==2.5.0
paramiko==3.0.0
pytest==7.2.0

# Development dependencies
# requirements-dev.txt
black==23.1.0
flake8==6.0.0
pylint==2.16.0
```

Install:
```bash
pip install -r requirements.txt
pip install -r requirements-dev.txt
```

#### Bash
```bash
# Check dependencies
check_dependencies() {
    local deps=("nmap" "curl" "jq")
    
    for cmd in "${deps[@]}"; do
        if ! command -v "$cmd" &> /dev/null; then
            echo "Error: $cmd not installed"
            return 1
        fi
    done
}
```

---

## Pre-commit Hooks Configuration

**`.pre-commit-config.yaml`**:
```yaml
repos:
  # Code formatting
  - repo: https://github.com/psf/black
    rev: 23.1.0
    hooks:
      - id: black
        language_version: python3

  # Linting
  - repo: https://github.com/PyCQA/flake8
    rev: 6.0.0
    hooks:
      - id: flake8
        args: ['--max-line-length=100']

  # Shell linting
  - repo: https://github.com/koalaman/shellcheck-py
    rev: v0.9.0.2
    hooks:
      - id: shellcheck
        args: ['--severity=warning']

  # Git safety
  - repo: https://github.com/pre-commit/pre-commit-hooks
    rev: v4.4.0
    hooks:
      - id: trailing-whitespace
      - id: end-of-file-fixer
      - id: check-yaml
      - id: check-added-large-files
      - id: check-merge-conflict
      - id: detect-private-key
```

Install: `pre-commit install`

---

## CI/CD Standards

**`.github/workflows/quality-check.yml`**:
```yaml
name: Code Quality

on: [push, pull_request]

jobs:
  quality:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v3
      
      - name: Set up Python
        uses: actions/setup-python@v4
        with:
          python-version: 3.11
      
      - name: Install dependencies
        run: |
          pip install -r requirements-dev.txt
      
      - name: Run Black formatter check
        run: black --check .
      
      - name: Run Flake8 linter
        run: flake8 scripts/ tests/
      
      - name: Run tests
        run: pytest tests/ -v
```

---

**Last Updated**: December 2024
**Version**: 1.0
