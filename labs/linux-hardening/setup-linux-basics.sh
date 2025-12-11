#!/bin/bash
# Linux Hardening Lab 1: Basic Linux Skills Setup
# This script sets up the environment for practicing Linux fundamentals

set -euo pipefail

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Functions
print_status() {
    echo -e "${GREEN}[✓]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[!]${NC} $1"
}

print_error() {
    echo -e "${RED}[✗]${NC} $1"
}

# Check if running as root
if [[ $EUID -eq 0 ]]; then
    print_error "Please do NOT run this script as root"
    exit 1
fi

print_status "Starting Linux Fundamentals Lab Setup"

# Create lab directory structure
print_status "Creating lab directories..."
mkdir -p ~/labs/linux-fundamentals/{files,scripts,logs}
cd ~/labs/linux-fundamentals

print_status "Creating test files..."

# Create sample files for practice
cat > files/sample.txt << 'EOF'
This is a sample file for text processing exercises.
Line 2 contains some data
Line 3 has important information
Line 4: practice pattern matching
Line 5: final sample line
EOF

print_status "Creating practice scripts..."

# Create a simple script for testing
cat > scripts/hello.sh << 'EOF'
#!/bin/bash
# Simple hello world script

echo "Hello, Linux Fundamentals Lab!"
echo "This script demonstrates basic bash capabilities"
echo "Date: $(date)"
EOF

chmod +x scripts/hello.sh

print_status "Creating documentation..."

cat > LAB_INSTRUCTIONS.md << 'EOF'
# Linux Fundamentals Practice Lab

## Exercises

### 1. File System Navigation
```bash
# Navigate to home directory
cd ~

# Show current directory
pwd

# List files
ls -la

# Change to lab directory
cd ~/labs/linux-fundamentals

# List subdirectories
ls -R
```

### 2. File Operations
```bash
# Copy file
cp files/sample.txt files/sample-backup.txt

# Move file
mv files/sample-backup.txt files/backup.txt

# Show file contents
cat files/sample.txt

# Show first/last lines
head -3 files/sample.txt
tail -3 files/sample.txt

# Count words/lines/characters
wc -l files/sample.txt
wc -w files/sample.txt
```

### 3. Text Processing
```bash
# Search for pattern
grep "pattern" files/sample.txt

# Search with line numbers
grep -n "important" files/sample.txt

# Case-insensitive search
grep -i "IMPORTANT" files/sample.txt

# Count matching lines
grep -c "Line" files/sample.txt
```

### 4. Process Management
```bash
# List running processes
ps aux

# Show specific process
ps aux | grep bash

# Monitor real-time processes
top

# Kill a process
# kill <PID>

# Find process ID
pgrep bash
```

### 5. Permissions
```bash
# View permissions
ls -l files/

# Change permission (read/write/execute)
chmod 644 files/sample.txt

# Recursive permission change
# chmod -R 755 scripts/

# Change owner (if you have rights)
# chown user:group file
```

### 6. Running Scripts
```bash
# Execute script
bash scripts/hello.sh

# Or make executable
chmod +x scripts/hello.sh
./scripts/hello.sh
```

## Challenges

1. Create a file named "test.txt" with 5 lines of text
2. Copy it to "test-backup.txt"
3. Search for a specific word in both files
4. Count total lines in both files
5. Move backup file to a new "backups" subdirectory
6. Create a script that echoes your name
7. Make the script executable and run it

## Tips
- Use `man` command for help: `man ls`
- Use `--help` flag: `ls --help`
- Use `history` to see previous commands
- Use Ctrl+R to search command history
- Tab key autocompletes file names

## Solution Check
Run these commands to verify your work:
```bash
ls -la files/
ls -la backups/
./scripts/hello.sh
cat test-backup.txt | wc -l
```
EOF

print_status "Creating sample configuration file..."

cat > files/.bashrc_sample << 'EOF'
# Sample bashrc configuration for learning

# Alias examples
alias ll='ls -lah'
alias back='cd -'
alias mkdir='mkdir -p'

# Function examples
mkcd() {
    mkdir -p "$1"
    cd "$1"
}

# Export path example
# export PATH="$PATH:~/scripts"

# Prompt customization (if desired)
# PS1='[\u@\h \W]\$ '

echo "Loaded sample bashrc"
EOF

print_status "Creating practice log template..."

cat > logs/practice-log.md << 'EOF'
# Linux Fundamentals Practice Log

## Date: [Fill in]

### Exercises Completed
- [ ] File system navigation
- [ ] File operations
- [ ] Text processing
- [ ] Process management
- [ ] Permissions
- [ ] Script execution

### Commands Learned
- Command: `pwd`
  Purpose: Print working directory
  Example: `pwd`

- Command: `ls`
  Purpose: List directory contents
  Example: `ls -la`

### Challenges Completed
- [ ] Create and manage test files
- [ ] Text searching and counting
- [ ] Script creation and execution
- [ ] Permission modification

### Issues Encountered
[Describe any problems]

### Solutions Found
[How you resolved them]

### Next Steps
[What to practice next]
EOF

print_status "Setting up directory permissions..."
chmod 755 scripts/
chmod 755 files/

print_status "Creating environment verification script..."

cat > verify-setup.sh << 'EOF'
#!/bin/bash
# Verification script for lab setup

echo "=== Linux Fundamentals Lab Verification ==="
echo ""

echo "1. Checking directories..."
[[ -d files ]] && echo "   ✓ files directory" || echo "   ✗ files directory missing"
[[ -d scripts ]] && echo "   ✓ scripts directory" || echo "   ✗ scripts directory missing"
[[ -d logs ]] && echo "   ✓ logs directory" || echo "   ✗ logs directory missing"

echo ""
echo "2. Checking files..."
[[ -f files/sample.txt ]] && echo "   ✓ sample.txt" || echo "   ✗ sample.txt missing"
[[ -f scripts/hello.sh ]] && echo "   ✓ hello.sh" || echo "   ✗ hello.sh missing"
[[ -f LAB_INSTRUCTIONS.md ]] && echo "   ✓ LAB_INSTRUCTIONS.md" || echo "   ✗ instructions missing"

echo ""
echo "3. Testing hello.sh script..."
if bash scripts/hello.sh > /dev/null 2>&1; then
    echo "   ✓ Script executes successfully"
else
    echo "   ✗ Script execution failed"
fi

echo ""
echo "4. File statistics..."
echo "   Total files in lab directory: $(find . -type f | wc -l)"
echo "   Total subdirectories: $(find . -type d | wc -l)"

echo ""
echo "=== Setup Verification Complete ==="
EOF

chmod +x verify-setup.sh

# Run verification
print_status "Running setup verification..."
bash verify-setup.sh

print_status "Lab setup completed successfully!"
echo ""
echo "Next steps:"
echo "1. Read LAB_INSTRUCTIONS.md: cat LAB_INSTRUCTIONS.md"
echo "2. Practice file operations in files/ directory"
echo "3. Run the hello script: bash scripts/hello.sh"
echo "4. Document your progress in logs/practice-log.md"
echo "5. Complete all exercises and challenges"
echo ""
echo "Current directory: $(pwd)"
ls -la
