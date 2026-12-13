# 🐧 Linux Administration Projects

### Five Practical Linux System Administration Projects Using Bash Scripting

![Linux](https://img.shields.io/badge/OS-Ubuntu%2024.04-orange?logo=ubuntu)
![Shell](https://img.shields.io/badge/Shell-Bash-green?logo=gnubash)
![Platform](https://img.shields.io/badge/Platform-WSL2-blue)
![Projects](https://img.shields.io/badge/Projects-5-success)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

---

## 📌 Project Overview

This repository contains five practical Linux System Administration projects developed as part of an **L&T EduTech Group Activity (G3)**.

The main objective of these projects is to understand and implement essential Linux system administration tasks using Bash scripting and Linux command-line utilities.

The projects cover user and group management, network troubleshooting, automated backup and restoration, Logical Volume Management (LVM), and system boot and logging analysis.

Each project includes Bash scripts, implementation documentation, and supporting evidence of practical execution.

---

## 👨‍🎓 Student Information

| Detail | Information |
|---|---|
| Name | Rohit Ranjan Chaurasiya |
| Roll Number | 25SCSE1290010 |
| Course | B.Tech CSE (Cyber Security) |
| University | Galgotias University |
| Activity | L&T EduTech Group Activity |
| Group | G3 |
| GitHub | [@rohitranjan444](https://github.com/rohitranjan444) |

---

## 🛠️ Technologies and Tools Used

| Technology / Tool | Purpose |
|---|---|
| Ubuntu 24.04 LTS | Linux environment |
| Windows Subsystem for Linux 2 (WSL2) | Running Ubuntu on Windows |
| Bash Shell | Automation and scripting |
| Linux CLI | System administration |
| SSH / Networking Utilities | Network diagnostics |
| tar and gzip | Backup and compression |
| SHA256 | Backup integrity verification |
| Cron | Scheduled backup configuration |
| LVM | Logical volume management |
| systemctl | Service management |
| journalctl | System log analysis |
| rsyslog | System logging |
| logrotate | Log rotation |

---

# 📂 Project Details

## 1️⃣ Project 1 – Automated User Management

**Objective:** Automate Linux user and group administration using Bash scripting.

### Key Features

- Create new Linux users.
- Delete existing users.
- Create and manage groups.
- Assign users to groups.
- Configure file permissions.
- Generate system and activity reports.
- Maintain logs of administrative operations.

### Concepts Covered

- Linux user management
- Group management
- `useradd` and `userdel`
- `groupadd`
- `chmod` and file permissions
- Bash scripting and logging

### Main Script

`user_manager.sh`

### Execution

```bash
chmod +x user_manager.sh
sudo ./user_manager.sh
```

---

## 2️⃣ Project 2 – Network Troubleshooting Toolkit

**Objective:** Develop a Bash-based toolkit to diagnose and troubleshoot common Linux network issues.

### Key Features

- Display IP address and network interface information.
- Check network connectivity using ping.
- Display routing information.
- Perform traceroute diagnostics.
- Perform forward and reverse DNS lookups.
- Check network ports.
- Inspect firewall status and rules.
- Generate network diagnostic logs.

### Concepts Covered

- IP addressing
- DNS resolution
- Network routing
- Connectivity testing
- Port checking
- Firewall inspection
- Network troubleshooting

### Main Script

`network_toolkit.sh`

### Execution

```bash
chmod +x network_toolkit.sh
sudo ./network_toolkit.sh
```

---

## 3️⃣ Project 3 – Automated Backup and Restore System

**Objective:** Implement an automated backup and restoration system using Bash scripting.

### Key Features

- Create full backups.
- Create incremental backups.
- Compress backup archives using tar and gzip.
- Generate SHA256 checksums.
- Verify backup integrity.
- Restore full backups.
- Restore incremental backups.
- Configure scheduled backups using cron.
- Maintain backup logs.

### Concepts Covered

- Backup automation
- Full and incremental backups
- File compression
- Data restoration
- SHA256 verification
- Cron scheduling
- Backup integrity

### Main Scripts

- `backup_system.sh`
- `restore_system.sh`

### Execution

```bash
chmod +x backup_system.sh restore_system.sh
./backup_system.sh
./restore_system.sh
```

**Note:** The practical tests used a sample `test_data` directory. Cron scheduling was configured and verified; unattended scheduled execution was not independently observed during testing.

---

## 4️⃣ Project 4 – Linux Logical Volume Management (LVM)

**Objective:** Understand and implement Linux storage management using Logical Volume Management.

### Key Features

- Prepare a storage partition.
- Create a Physical Volume (PV).
- Create a Volume Group (VG).
- Create a Logical Volume (LV).
- Format the logical volume using ext4.
- Mount the logical volume.
- Extend the logical volume.
- Verify filesystem size and data integrity.
- Verify data persistence after the storage operation.

### Concepts Covered

- Disk partitioning
- Physical Volumes
- Volume Groups
- Logical Volumes
- Filesystem creation
- Mounting
- Logical volume extension
- Storage verification

### Main Script

`lvm_provision_audit.sh`

### Important Practical Note

The LVM practical was performed using a **2 GB disk image attached as a loop device (`/dev/loop0`)** in the Ubuntu WSL2 environment, rather than physical disks.

The logical volume was successfully created, mounted, extended from 1 GB to 1.6 GB, and verified.

The included script is a read-only LVM status and audit script.

---

## 5️⃣ Project 5 – Linux Boot Process and System Logging

**Objective:** Understand Linux boot information, system services, and logging mechanisms.

### Key Features

- Inspect Linux boot parameters.
- Examine boot history.
- Analyse system logs.
- Inspect authentication and kernel logs.
- Check rsyslog service status.
- Test system logging using the logger command.
- Inspect log rotation configuration.
- Check systemd service status.
- Identify failed services.
- Generate a system audit report.

### Concepts Covered

- Linux boot information
- Kernel parameters
- systemd
- journalctl
- rsyslog
- Authentication logs
- Log rotation
- Service monitoring
- System troubleshooting

### Main Script

`boot_logging.sh`

### Execution

```bash
chmod +x boot_logging.sh
sudo ./boot_logging.sh
```

**Important Environment Note:** The project was performed in Ubuntu WSL2. Traditional GRUB boot-menu and kernel recovery simulations were not performed because of WSL2 environment limitations. The project focuses on boot information inspection, service auditing, and logging analysis.

---

# 📊 Project Testing and Verification

The following practical activities were tested and verified:

| Project | Verification |
|---|---|
| Project 1 | User creation, deletion, group creation, permissions and logs |
| Project 2 | IP configuration, ping, DNS, routing, port and firewall checks |
| Project 3 | Full backup, incremental backup, restoration and checksum verification |
| Project 4 | PV, VG, LV, filesystem, mounting and logical volume extension |
| Project 5 | Boot information, system logs, rsyslog, log rotation and service status |

### Script Syntax Validation

All six included Bash scripts passed Bash syntax validation using:

```bash
bash -n script_name.sh
```

The syntax validation report is available in:

`SCRIPT_SYNTAX_CHECKS.txt`

---

# 📄 Project Reports and Documentation

The repository includes individual project reports and a consolidated report.

| Document | Description |
|---|---|
| `Project_1_Report.pdf` | Automated User Management |
| `Project_2_Report.pdf` | Network Troubleshooting |
| `Project_3_Report.pdf` | Backup and Restore |
| `Project_4_Report.pdf` | Logical Volume Management |
| `Project_5_Report.pdf` | Boot and Logging |
| `Consolidated_Linux_Administration_Report.pdf` | Complete documentation of all five projects |
| `Linux_Administration_All_Screenshots.pdf` | Combined practical screenshots of all five projects |

---

# 🚀 How to Run the Projects

### Step 1 – Install Ubuntu

Install Ubuntu 24.04 LTS or use another compatible Linux distribution.

### Step 2 – Clone the Repository

```bash
git clone https://github.com/rohitranjan444/Linux-Administration-Projects.git
```

### Step 3 – Open the Project Directory

```bash
cd Linux-Administration-Projects
```

### Step 4 – Give Execution Permission

```bash
chmod +x *.sh
```

### Step 5 – Execute the Required Script

For example:

```bash
sudo ./user_manager.sh
```

**Note:** Run each script according to its requirements. Some administrative operations require root privileges. Review the script before executing it, and use a test environment for operations that modify users, storage, or system configuration.

---

# 📸 Evidence and Screenshots

Practical screenshots are included in the combined evidence PDF:

`Linux_Administration_All_Screenshots.pdf`

The screenshots document the execution and verification of all five projects.

---

# 🎯 Learning Outcomes

Through these projects, I gained practical knowledge of:

- Linux command-line administration.
- Bash scripting and automation.
- User and group management.
- Network diagnostics and troubleshooting.
- Backup and restoration techniques.
- Data integrity verification.
- Linux storage management using LVM.
- System logging and service monitoring.
- Cron scheduling.
- Practical Linux troubleshooting.

---

# 🔮 Future Improvements

Possible future enhancements include:

- More advanced backup scheduling and retention management.
- Email notifications for backup failures.
- Enhanced network monitoring.
- Automated storage monitoring.
- Improved logging and alerting.
- More extensive testing on a dedicated Linux virtual machine.

---

## 👨‍💻 Author

**Rohit Ranjan Chaurasiya**

B.Tech CSE (Cyber Security)  
Galgotias University

GitHub: [rohitranjan444](https://github.com/rohitranjan444)

Repository: [Linux-Administration-Projects](https://github.com/rohitranjan444/Linux-Administration-Projects)

---

⭐ If you find this project useful, consider giving the repository a star!

**Thank you for visiting this repository.**
