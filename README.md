# Terraform Infrastructure as Code (AWS)

Production-ready modular Infrastructure as Code (IaC) written in Terraform to provision scalable, highly available AWS cloud architecture.

## Architecture Highlights
- **Networking**: VPC with multi-AZ Public & Private Subnets, NAT Gateways, Internet Gateway.
- **Compute**: Auto Scaling Group (ASG) across multiple AZs behind an Application Load Balancer.
- **Security**: Strict Security Groups, IAM roles with least privilege access, S3 encryption.
- **State Management**: Remote S3 state backend with DynamoDB state locking.

## Usage
```bash
terraform init
terraform plan -var-file="environments/dev/terraform.tfvars"
terraform apply
```
