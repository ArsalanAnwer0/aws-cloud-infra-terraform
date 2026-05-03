# AWS Multi-Tier Infrastructure with Terraform

AWS multi-tier infrastructure built with Terraform across two availability zones.

## Architecture

![Architecture Diagram](image.png)

- **VPC** (10.0.0.0/16) with public, private, and database subnets across 2 AZs
- **Internet Gateway** for public internet access
- **NAT Gateways** (one per AZ) for private subnet outbound traffic
- **Application Load Balancer** in public subnets
- **EC2 instances** (frontend + backend) in private subnets
- **RDS PostgreSQL** with Multi-AZ standby in database subnets

## Usage

1. Clone the repository
2. Copy the example vars file and fill in your values:
   ```
   cp terraform.tfvars.example terraform.tfvars
   ```
3. Initialize and apply:
   ```
   terraform init
   terraform plan
   terraform apply
   ```

## Requirements

- Terraform >= 1.0
- AWS CLI configured with valid credentials
