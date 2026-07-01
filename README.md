# Learn Terraform Project

A hands-on learning project for mastering Terraform and AWS infrastructure-as-code.

## Quick Start

```bash
terraform init      # Initialize Terraform
terraform plan      # Preview changes
terraform apply     # Create infrastructure
terraform destroy   # Clean up resources
```

## Project Structure

- `main.tf` - Main Terraform configuration with AWS resources
- `variables.tf` - Input variables for configuration
- `terraform.tfstate` - Current infrastructure state
- `terraform.tfstate.backup` - Previous state backup
- `LEARNING.md` - Detailed learning documentation

## Infrastructure

This project creates a complete AWS VPC with:
- VPC (Virtual Private Cloud)
- Subnet with specific CIDR block
- Internet Gateway for connectivity
- Route Table for traffic routing
- Security Group (allows SSH, HTTP, HTTPS)
- Network Interface with static IP
- Elastic IP for public access

## AWS Region

- **Primary Region**: ap-southeast-1 (Singapore)
- **Availability Zone**: ap-southeast-1a

## Documentation

See [LEARNING.md](LEARNING.md) for comprehensive learning notes, architecture details, and key concepts covered in this project.

## Current Status

✅ Terraform configuration complete
✅ Infrastructure deployed
✅ State tracking enabled
