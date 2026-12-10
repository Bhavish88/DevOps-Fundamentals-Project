# Cloud-Based Linux Server Deployment with GitHub Version Control and Automation

## 1. Project Overview
This project demonstrates end-to-end cloud infrastructure provisioning, Linux server administration, web server deployment, Bash automation, log monitoring, and Git version control for **ABC Technologies** (ITvedant DevOps Fundamentals Mini Project — Batch A531).

## 2. AWS Architecture
- **Region:** Asia Pacific (Mumbai) `ap-south-1`
- **Custom VPC:** `devops-project-vpc` (`10.0.0.0/16`)
- **Public Subnet:** `devops-public-subnet` (`10.0.1.0/24` in `ap-south-1a`, auto-assign public IP enabled)
- **Internet Gateway:** `devops-igw` attached to `devops-project-vpc`
- **Route Table:** `devops-public-rt` routing `0.0.0.0/0` to `devops-igw`
- **Security Group:** `devops-web-sg` allowing inbound SSH (Port 22) and HTTP (Port 80)
- **Compute:** Ubuntu Server EC2 instance running Apache2

## 3. Installation Steps
1. Provisioned custom VPC, Public Subnet, Internet Gateway, Route Table, and Security Group on AWS.
2. Launched an Ubuntu EC2 instance inside the public subnet and connected via SSH.
3. Updated system packages and installed `git`, `apache2`, `curl`, and `vim`.
4. Deployed custom `index.html` to `/var/www/html/index.html` and verified access via EC2 Public IP.
5. Created and tested Bash scripts for server health monitoring, Apache auto-recovery, and timestamped backups.
6. Analyzed `/var/log/auth.log` and `journalctl` logs to generate `log-report.txt`.

## 4. Commands Used
```bash
sudo apt update && sudo apt upgrade -y
sudo apt install -y git apache2 curl vim
sudo systemctl enable --now apache2
sudo cp ~/DevOps-Fundamentals-Project/index.html /var/www/html/index.html
chmod +x health-check.sh apache-monitor.sh backup.sh
git init && git checkout -b feature/automation-scripts && git checkout main && git merge feature/automation-scripts

DevOps-Fundamentals-Project/
├── README.md
├── index.html
├── health-check.sh
├── apache-monitor.sh
├── backup.sh
├── log-report.txt
├── screenshots/
│   ├── aws-setup.png
│   ├── website.png
│   └── github.png
└── documentation/
    └── Project_Report.pdf

6. Challenges Faced
HTTP Connection Timeout: Initial browser access to the EC2 Public IP timed out; resolved by verifying inbound port 80 (0.0.0.0/0) in the Security Group and confirming Apache service status.

Blank Page Rendering: Resolved by setting proper read permissions (644) on /var/www/html/index.html and performing a browser hard refresh.

7. Learning Outcomes
Configured isolated AWS networking (VPC, Subnet, IGW, Route Table, Security Group) and EC2 compute.

Managed Ubuntu packages, file permissions, and Apache web hosting.

Automated routine operational checks, service recovery, and backups using Bash scripting.

Audited Linux authentication and system logs for troubleshooting and security monitoring.

Practiced Git branching, merging, and remote repository workflows on GitHub.
