# Bash Automation Scripts (Q2 — CO2)

**Author:** Kartik Kandpal  

## Included Scripts
1. **`system_health_check.sh`**: Audits system uptime, memory consumption, and root filesystem utilization against an 80% threshold, saving output to a timestamped `.log` file.
2. **`backup_project.sh`**: Accepts a target directory path, validates its existence, and generates a timestamped `.tar.gz` compressed backup archive inside `backups/`.

## Execution Commands
```bash
chmod +x system_health_check.sh backup_project.sh
./system_health_check.sh
./backup_project.sh ../Linux
