# Linux administration lab

`scripts/health_check.sh` covers disk, memory, SSH configuration and logs. `backup.sh` creates timestamped archives. The lab is implemented and statically reviewed but not runtime-tested because this Windows environment has no operational WSL Ubuntu distribution. Service, package, firewall, users/groups and permissions are documented as non-destructive exercises in a disposable Linux VM: `useradd`, `chmod`, `systemctl`, `journalctl`, `ss`, `ufw`, and package inspection.
