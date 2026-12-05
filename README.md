# ☁️ AWS VPC Peering – Private Network Communication

**Connecting Two AWS VPCs Through Private Networking**

![AWS](https://img.shields.io/badge/AWS-Cloud-orange?logo=amazonaws) ![EC2](https://img.shields.io/badge/Compute-EC2-yellow) ![Networking](https://img.shields.io/badge/Networking-VPC%20Peering-blue) ![Ubuntu](https://img.shields.io/badge/OS-Ubuntu-E95420?logo=ubuntu) ![Status](https://img.shields.io/badge/Status-Completed-success)

---

## 📌 Project Overview

This project connects two separate AWS Virtual Private Clouds (VPCs) using VPC Peering. It allows EC2 instances in both VPCs to communicate privately using their private IP addresses. I configured subnets, route tables, and Security Groups to manage network traffic. I also used a Bastion Host to access private EC2 instances securely. Finally, I tested communication in both directions and performed network failure and recovery testing.

## 🏗️ Architecture

<img width="1672" height="941" alt="architecture png" src="https://github.com/user-attachments/assets/fe32daef-1bfb-4b66-ad56-7c3fc8c27d5d" />


| Component | Configuration |
|---|---|
| AWS Region | Asia Pacific (Sydney) |
| VPC-A | `10.10.0.0/16` |
| VPC-B | `10.20.0.0/16` |
| VPC-A Public Subnet | `10.10.1.0/24` |
| VPC-A Private Subnet | `10.10.2.0/24` |
| VPC-B Private Subnet | `10.20.1.0/24` |
| EC2 Instances | 3 Ubuntu instances |
| Peering Connection | `pcx-024856214c0d1b30a` |
| Peering Status | Active |

## ⚙️ Technical Implementation

- **VPC Configuration:** Created two separate VPCs with non-overlapping CIDR blocks.
- **Subnet Design:** Configured public and private subnets.
- **VPC Peering:** Established an active connection between both VPCs.
- **Routing:** Added routes for private communication through VPC Peering.
- **Security:** Configured Security Groups for SSH and ICMP traffic.
- **Bastion Host:** Used SSH `ProxyCommand` to access private EC2 instances without public IP addresses.
- **Testing:** Performed bidirectional connectivity, controlled failure, and recovery testing.

## 🧪 Connectivity Testing

| Test | Result |
|---|---|
| VPC-A → VPC-B | ✅ Successful – 0% packet loss |
| VPC-B → VPC-A | ✅ Successful – 0% packet loss |
| SSH through Bastion | ✅ Successful |
| ICMP Blocking | 🚫 100% packet loss |
| ICMP Restoration | ✅ Connectivity restored |

**Example command:**

```bash
ping -c 4 10.20.1.33
```

> **Note:** A pre-peering baseline test was not captured.

> ## 🛠️ Scripts & Automation

This project includes supporting Bash scripts to simplify connectivity testing and SSH access through the Bastion Host.

| Script | Purpose |
|---|---|
| `connectivity-test.sh` | Tests private network connectivity between EC2 instances using ping. |
| `ssh-bastion.sh` | Helps connect to a private EC2 instance through the Bastion Host. |

**Note:** These are supporting automation scripts. The AWS infrastructure was configured using the AWS Management Console.

## 🌍 Real-World Application

Companies can use VPC Peering to connect application and database servers hosted in separate VPCs. This allows them to exchange data privately while using Security Groups to control access. It is useful for organizations that need separate but connected cloud environments.

*This project demonstrates the networking foundation; an actual application and database deployment is not included.*

## 🛠️ Technologies Used

`Amazon VPC` · `Amazon EC2` · `VPC Peering` · `Route Tables` · `Security Groups` · `Ubuntu Linux` · `SSH ProxyCommand` · `AWS CLI` · `GitHub`

## 🧠 Key Learnings

- AWS cloud networking and VPC architecture.
- CIDR addressing and subnet configuration.
- Private routing and VPC Peering.
- Security Group configuration.
- Bastion Host and SSH access.
- Network troubleshooting and failure recovery.

## 📁 Repository Structure

```text
AWS-VPC-Peering-Project/
│
├── AWS-VPC-Peering/
│   │
│   ├── Architecture/
│   │   └── architecture png.png
│   │
│   ├── Documentation/
│   │   └── Shreyash_Bhagyesh_Sawant_AWS_VPC_Peering_Report the final_compressed.pdf
│   │
│   ├── Screenshots/
│   │   ├── 01-VPC-Configuration/
│   │   ├── 02-Subnet-Configuration/
│   │   ├── 03-Internet-Gateway/
│   │   ├── 04-VPC-Peering/
│   │   ├── 05-EC2-Instances/
│   │   ├── 06-Security-Groups/
│   │   └── 07-Connectivity-Testing/
│   │
│   └── Scripts/
│       ├── README.md
│       ├── connectivity-test.sh
│       └── ssh-bastion.sh
│
├── README.md
└── LICENSE
```

## 📄 Project Documentation

For detailed implementation steps, AWS configurations, architecture, and testing evidence:

https://drive.google.com/file/d/1EKWSYmSLWcHPNlIJA4yFuqkulQZ_-Sym/view?usp=drive_link
## 🚀 Future Scope

- Infrastructure automation using Terraform.
- Monitoring with Amazon CloudWatch.
- Exploring AWS Transit Gateway.
- Implementing application-to-database communication across VPCs.

## 👨‍💻 Author

**Shreyash Bhagyesh Sawant**

B.Tech – Computer Science and Engineering (AI & ML)  
Smt. Indira Gandhi College of Engineering (SIGCE)  
Batch: 4
