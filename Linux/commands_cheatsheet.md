# Linux Commands Cheat Sheet (System Documentation)

| Category | Command | What it does |
|---|---|---|
| Navigation | `pwd` | Print current directory |
| | `ls -la` | List all files with details |
| | `cd <dir>` | Change directory |
| Files | `mkdir`, `touch` | Create folder / empty file |
| | `cp`, `mv`, `rm` | Copy / move-rename / delete |
| | `cat`, `less`, `head`, `tail` | View file contents |
| Search | `grep "text" file` | Search text inside files |
| | `find . -name "*.sh"` | Find files by name |
| Permissions | `chmod +x file.sh` | Make a script executable |
| | `chown user file` | Change owner |
| System | `uname -a`, `uptime` | Kernel info, uptime |
| | `df -h`, `free -h` | Disk and memory usage |
| | `ps aux`, `top` | Running processes |
| Network | `ip addr`, `ping` | IP info, connectivity test |
| Packages | `sudo apt update && sudo apt install <pkg>` | Install software (Debian/Ubuntu) |

## Notes
- `>` overwrites a file, `>>` appends, `|` sends output of one command into another.
- Always run `chmod +x script.sh` before `./script.sh`.
