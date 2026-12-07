# B3 Linux System Audit


## Overview

My system audit tool was made to collect and display important Linux system information, and identify potential security risks on the system. It looks over system details, user privelages, disk usage. listening network sockets, UFW firewall status, and TCP port 22. It then displays a quick summary of the system's configuration and clearly shows findings that might require further investigation.



## Features

- System Information: Displays the system hostname, the current active user, the kernel name/version, system architecture, and the operating system

- User& Privelage Information: Displays user ID, primary group ID, all current user groups, and sudo group membership

- Disk Information: Displays disk size, the space currently used on the disk, how much disk space is available in human-readable units as well as percentage

- Network Security Information: Shows all TCP listening sockets and UDP sockets, broken down into columns (Netid, State, Recv-Q, Send-Q, Local Address:Port, Peer Address:Port)

- Firewall Security Check: checks if the firewall/UFW is installed, and displays the firewall status

- SSH Security Check: Checks for TCP listeners on port 22, the default SSH port.

## Requirements

- A Linux operating system with Bash
- Standard Linux utilities (hostname, uname, id, df, grep, cut, awk, ss)
- UFW (optional. This is for firewall status check)
- Sudo privelages required to get UFW firewall status

## Usage

1. Open a Linux terminal and run:

```bash
git clone https://github.com/B3Dev-cyber/linux-system-audit.git
```
2. Navigate into the project directory:

```
cd linux-system-audit
```
3. Run the audit script:

```
bash audit.sh
```
4. Authentication if needed

If sudo authentication is unavailable, the firewall check will report as UNKNOWN. Run sudo -v before executing the script to refresh authentication:

```
	sudo -v
	bash audit.sh
```

The script will then finally display the summary of system information, disk usage, network sockets, firewall status, and the status of TCP port 22.



## Limitations

- Basic Security Checks. This tool will only perform basic Linux system inspection, it is not a vulnerability scanner
- SSH Detection. The script ONLY checks TCP port 22, so SSH servers running on different ports have a possibility of not being detected.
- Firewall Detection. The script checks for UFW specifically. It does not inspect other firewall systems.
- Administrator Privelages. The firewall status may display UNKNOWN if the script cannot obtain the necessary permissions. Some information might also be hidden in the summary.
- Real-Time Monitoring. The script only examines the system when it is executed. It does not continuously look for security changes.
