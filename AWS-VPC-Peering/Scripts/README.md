# AWS VPC Peering – Supporting Scripts

This folder contains Bash scripts for testing private network connectivity and accessing private EC2 instances through a Bastion Host.

## Files Included

| File | Purpose |
|---|---|
| `connectivity-test.sh` | Tests ICMP connectivity between private EC2 instances |
| `ssh-bastion.sh` | Connects to a private EC2 instance through the Bastion Host |

## Requirements

- Ubuntu Linux or WSL Ubuntu
- Bash shell
- OpenSSH client
- Ping utility
- Properly configured AWS route tables and Security Groups

## 1. Connectivity Testing

Make the script executable:

```bash
chmod +x connectivity-test.sh
```

Test connectivity to VPC-B:

```bash
./connectivity-test.sh 10.20.1.33
```

For reverse connectivity, run the script from the VPC-B private EC2 instance:

```bash
./connectivity-test.sh 10.10.2.143
```

The script sends four ICMP requests and displays the connectivity result.

## 2. SSH Through Bastion Host

Make the script executable:

```bash
chmod +x ssh-bastion.sh
```

Connect to the VPC-B private EC2 instance:

```bash
./ssh-bastion.sh ~/.ssh/AWS-VPC-Peering-Key.pem
```

To connect to another private instance:

```bash
./ssh-bastion.sh ~/.ssh/AWS-VPC-Peering-Key.pem 10.10.2.143
```

The script uses SSH ProxyCommand to establish a connection through the Bastion Host.

## Project Configuration

- AWS Region: Asia Pacific (Sydney)
- Region Code: `ap-southeast-2`
- Bastion Host Public IP: `3.27.235.7`
- VPC-A Private EC2 IP: `10.10.2.143`
- VPC-B Private EC2 IP: `10.20.1.33`

## Security Notes

- Never upload your private `.pem` key file to GitHub.
- Keep your private key securely stored on your local machine.
- Ensure the required SSH and ICMP Security Group rules are configured.

**Note:** These scripts support connectivity testing and SSH access. They do not create or modify AWS resources.
