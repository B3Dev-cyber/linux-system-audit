#!/bin/bash

echo "==== B3 LINUX SYSTEM AUDIT ===="
echo
echo "Welcome to B3's System Audit Tool."
echo
echo "==== SYSTEM INFORMATION ===="
echo "Hostname: $(hostname)"
echo "Curent User: $(whoami)"
echo "Kernel Name: $(uname)"
echo "Kernel version: $(uname -r)"
echo "System Architecture: $(uname -m)"
echo "Operating System: $(grep PRETTY_NAME /etc/os-release | cut -d= -f2 | tr -d '"')"
echo
echo "==== USER & PRIVELAGE INFORMATION ===="
echo
echo "User ID: $(id -u)"
echo "Primary Group ID: $(id -g)"
echo "Current User Groups: $(id -nG)"

if id -nG | grep -q "sudo"; then
	echo "Sudo Group Membership: YES"
else
	echo "Sudo Group Membership: NO"
fi
echo
echo "==== DISK INFORMATION ===="

disk_info=$(df -h /)

disk_size=$(echo "$disk_info" | awk 'NR==2 {print $2}')
disk_used=$(echo "$disk_info" | awk 'NR==2 {print $3}')
disk_available=$(echo "$disk_info"| awk 'NR==2 {print $4}')
disk_percentage=$(echo "$disk_info" | awk 'NR==2 {print $5}')

echo "Disk Size: $disk_size"
echo "Disk Space Used: $disk_used"
echo "Disk Space Available: $disk_available"
echo "Disk Space in Percentage: $disk_percentage"
echo
echo "==== NETWORK SECURITY INFORMATION ===="
echo "Listening TCP/UDP Ports:"
ss -tuln
echo

echo "===== FIREWALL SECURITY CHECK ===="
echo

if command -v ufw >/dev/null 2>&1; then
	echo "UFW Instsalled: YES"

	if ufw_status=$(sudo -n ufw status 2>/dev/null); then

		if echo "$ufw_status" | grep -q "^Status: active$"; then
			echo "Firewall Status: ACTIVE"

		elif echo "$ufw_status" | grep -q "^Status: inactive$"; then
			echo "Firewall Status: INACTIVE"
			echo "[WARNING] UFW is inactive! Review firewall configuration."
		else
			echo "Firewall Status: UNKNOWN"
		fi
	else
		echo "Firewall Status: UNKNOWN (could not read UFW status)."
	fi
else
	echo "UFW Installed: NO"
fi

echo

echo "==== SSH SECURITY CHECK ===="

if ssh_listeners=$(ss -H -tln '( sport = :22 )'); then
	if [[ -n $ssh_listeners ]]; then
		echo "SSH Port 22: LISTENING"
		echo "[REVIEW]: Verify that SSH access is authorized."
	else
		echo "SSH Port 22: NOT LISTENING"
	fi
else
	echo "[ERROR] Unable to check port 22."
fi
