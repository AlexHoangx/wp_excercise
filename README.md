# AWS WordPress High Availability Deployment

This repository contains Infrastructure as Code (IaC) and configuration management code to deploy a highly available WordPress site on AWS using Terraform and Ansible with enterprise-grade secrets management.

## Architecture Overview

The solution deploys a multi-tier, highly available WordPress environment with clear separation between infrastructure provisioning and application configuration, integrated with AWS Secrets Manager for secure credential management.

### Core Components Structure
```
aws-wordpress-ha/
├── terraform/         # Infrastructure Layer
│   ├── main.tf         # Orchestrates all modules
│   ├── modules/        # Reusable infrastructure components
│   │   ├── vpc/        # Network foundation (VPC, subnets, NAT)
│   │   ├── security/   # IAM roles + Security groups + Secrets IAM
│   │   ├── database/   # RDS Multi-AZ MySQL
│   │   ├── compute/    # Auto Scaling + EC2 instances
│   │   ├── loadbalancer/ # ALB + Health checks
│   │   ├── secrets/    # AWS Secrets Manager integration
│   │   └── parameters/ # Systems Manager Parameter Store
└── ansible/            # Configuration Layer
    ├── playbook.yml    # Main orchestration
    └── roles/          # Service configuration
        ├── common/     # Base system setup
        ├── secrets/    # AWS Secrets Manager integration
        ├── nginx/      # Web server configuration
        ├── php/        # PHP-FPM runtime
        ├── wordpress/  # WordPress deployment with secrets
        └── monitoring/ # CloudWatch + secrets monitoring
```

### Infrastructure Components
- **VPC**: Custom VPC with public and private subnets across multiple Availability Zones
- **Load Balancer**: Application Load Balancer (ALB) for traffic distribution and health checks
- **Compute**: Auto Scaling Group with EC2 instances running WordPress
- **Database**: RDS MySQL with Multi-AZ deployment for high availability
- **Storage**: EFS for shared WordPress files, S3 for backups
- **Security**: Security groups, IAM roles with least privilege access
- **Secrets Management**: AWS Secrets Manager for credentials, Parameter Store for configuration
- **Encryption**: KMS keys for additional encryption layer in production

### Architecture Diagram
```
Internet Gateway
       |
Application Load Balancer (Public Subnets)
       |
   ┌───────┴───────┐
   |               |
Web Tier         Web Tier
(AZ-1a)          (AZ-1b)
   |               |
   └───────┬───────┘
           |
    Database Tier     AWS Secrets Manager
  (RDS Multi-AZ)  ←→  (Credentials & Salts)
```

## Prerequisites and Setup Requirements

### Required Software
- [Terraform](https://www.terraform.io/downloads.html) >= 1.0
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html) >= 2.9
- [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate permissions
- Python 3.x with boto3 and botocore

### AWS Permissions Required### AWS Permissions Required
Your AWS user/role needs comprehensive permissions for:
- **EC2**: Full Access (instances, security groups, key pairs)
- **VPC**: Full Access (networking components)
- **RDS**: Full Access (database management)
- **IAM**: Full Access (roles and policies creation)
- **EFS**: Full Access (file system management)
- **S3**: Full Access (backup storage)
- **CloudWatch**: Full Access (monitoring and logs)
- **Secrets Manager**: Full Access (credential management)
- **Systems Manager**: Parameter Store access
- **KMS**: Key management for encryption

