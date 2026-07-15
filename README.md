# Infrastructure as Code (IaC) - AWS Terraform Architecture

[![Terraform Version](https://img.shields.io/badge/terraform->=1.5.0-blue.svg)](https://www.terraform.io/)
[![Provider AWS](https://img.shields.io/badge/provider-aws_v5.0-orange.svg)](https://registry.terraform.io/providers/hashicorp/aws/latest)

This repository provisions a secure, fault-tolerant, and scalable AWS infrastructure using modular Terraform modules. Designed and maintained by **Atul Vyas**.

## Architecture Diagram (Logical)
```
                  [ Internet Gateway ]
                           │
             ┌─────────────┴─────────────┐
             ▼                           ▼
    [ Public Subnet 1A ]       [ Public Subnet 1B ]
    ┌──────────────────┐       ┌──────────────────┐
    │  App Load Balancer│◄─────┤  App Load Balancer│
    └────────┬─────────┘       └────────┬─────────┘
             │                           │
             └─────────────┬─────────────┘
                           ▼
             ┌───────────────────────────┐
             │   Private Security Group  │
             └─────────────┬─────────────┘
                           ▼
    [ Private Subnet 1A ]      [ Private Subnet 1B ]
    ┌──────────────────┐       ┌──────────────────┐
    │ EC2 ASG Instance │       │ EC2 ASG Instance │
    └──────────────────┘       └──────────────────┘
```

## Modular Structure
- `modules/vpc`: VPC creation, Internet Gateways, Public/Private subnets across AZs.
- `modules/security`: Fine-grained Security Groups for ALB and EC2 instances.
- `modules/ec2`: Launch Templates, Auto Scaling Group (ASG) setup.
- `modules/alb`: Application Load Balancer and Target Group setup.
- `environments/`: Environment-specific parameter files (`dev`, `prod`).

## Deployment Steps
1. **Initialize Terraform**:
   ```bash
   terraform init
   ```
2. **Review Execution Plan**:
   ```bash
   terraform plan -var-file="environments/dev/terraform.tfvars"
   ```
3. **Apply Provisioning**:
   ```bash
   terraform apply -var-file="environments/dev/terraform.tfvars"
   ```
