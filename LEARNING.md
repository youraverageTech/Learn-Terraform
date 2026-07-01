# My Terraform Learning Journey

## Project Overview

This project documents my journey learning **Terraform** - Infrastructure as Code (IaC) tool for AWS. Through this hands-on project, I've built a complete AWS VPC infrastructure with networking components, security groups, and network interfaces.

## What I've Learned

### Core Terraform Concepts

1. **Providers**
   - Configured AWS provider with a specific region and profile
   - Understanding how Terraform communicates with cloud providers

2. **Resources**
   - Creating and managing AWS resources declaratively
   - Resource naming conventions and tagging

3. **Variables**
   - Defining input variables for reusable configurations
   - Setting default values and variable types
   - Making infrastructure parametric and flexible

4. **Dependencies**
   - Implicit dependencies through resource references
   - Explicit dependencies using `depends_on`
   - Resource graph and execution order

5. **State Management**
   - Terraform maintains state files (terraform.tfstate, terraform.tfstate.backup)
   - State tracks real infrastructure and allows drift detection

### AWS Infrastructure Concepts

Through building this project, I've learned:

- **VPC (Virtual Private Cloud)**: Creating isolated networks on AWS
- **Subnets**: Dividing VPC into smaller network segments
- **Internet Gateway**: Enabling internet connectivity for VPC
- **Route Tables**: Defining traffic routing rules
- **Security Groups**: Managing inbound and outbound traffic rules
- **Network Interfaces**: Creating virtual network cards with specific IPs
- **Elastic IPs**: Static public IP addresses for instances

## Project Architecture

### Network Structure

```
VPC: 10.0.0.0/16
└── Subnet-1: 10.0.1.0/24 (ap-southeast-1a)
    └── Network Interface: 10.0.1.50
        └── Elastic IP: (Public IP)
```

### Security Configuration

- **Inbound Rules** (Allow from anywhere):
  - SSH (Port 22)
  - HTTP (Port 80)
  - HTTPS (Port 443)
- **Outbound Rules**: Allow all traffic

### Route Configuration

- IPv4 traffic (0.0.0.0/0) → Internet Gateway
- IPv6 traffic (::/0) → Internet Gateway

## Infrastructure Components Created

### 1. AWS VPC
- **CIDR Block**: 10.0.0.0/16
- **Name**: vpc-test
- Base for all other networking resources

### 2. Internet Gateway
- Enables communication between VPC instances and the internet
- Attached to VPC
- Used for routing internet-bound traffic

### 3. Route Table
- **Associated with**: Terraform VPC
- **Routes**:
  - All traffic (0.0.0.0/0) to Internet Gateway
  - All IPv6 traffic (::/0) to Internet Gateway
- Connected to Subnet-1

### 4. Subnet
- **CIDR Block**: 10.0.1.0/24
- **Availability Zone**: ap-southeast-1a
- Part of the VPC
- Associated with route table

### 5. Security Group
- **Name**: vpc-sg
- **Inbound**: SSH, HTTP, HTTPS from anywhere
- **Outbound**: All protocols to all destinations
- Attached to network interface

### 6. Network Interface
- **Private IP**: 10.0.1.50 (static)
- **Security Group**: vpc-sg
- **Subnet**: subnet-1

### 7. Elastic IP
- **Domain**: VPC
- **Associated Network Interface**: terraform-ni
- **Private IP Association**: 10.0.1.50
- **Dependency**: Internet Gateway (explicit)

### 8. EC2 Instance
- **AMI**: Ubuntu
- **key_name**: terraform-test-key-pair
- **Availability Zone**: ap-southeast-1a
- **Associated Network Interface**: terraform-ni

## Configuration Details

### Variables (variables.tf)
```
- aws_region: "ap-southeast-1" (configurable)
- instance_key_name: "terraform-test-key-pair" (for EC2 instances)
```

### Provider Configuration (main.tf)
```
- Region: ap-southeast-1
- Profile: dev1 (AWS credentials profile)
```

## Key Learnings & Best Practices

### What I Discovered

1. **Resource Naming**: Using descriptive names helps understand infrastructure at a glance
2. **Tagging**: Consistent tagging aids in resource management and cost tracking
3. **CIDR Blocks**: Understanding IP addressing is crucial for network design
4. **Security Groups**: Defining explicit rules is better than overly permissive rules
5. **Explicit Dependencies**: Using `depends_on` ensures proper resource creation order

### Best Practices Applied

- ✅ Used variables for configurable values
- ✅ Applied descriptive tags to resources
- ✅ Organized resources logically (network → subnet → security → interfaces)
- ✅ Used explicit dependencies where needed
- ✅ Maintained consistent naming conventions

## How to Use This Infrastructure

1. **Initialize Terraform**
   ```bash
   terraform init
   ```

2. **Review Planned Changes**
   ```bash
   terraform plan
   ```

3. **Apply Configuration**
   ```bash
   terraform apply
   ```

4. **View Outputs** (if defined)
   ```bash
   terraform output
   ```

5. **Destroy When Done**
   ```bash
   terraform destroy
   ```

## State Files

- **terraform.tfstate**: Current infrastructure state
- **terraform.tfstate.backup**: Previous state backup
- These files are crucial for Terraform operations and track infrastructure changes


## Challenges Overcome

- Understanding VPC networking and CIDR blocks
- Managing resource dependencies
- Configuring security groups properly
- Understanding Terraform's state management
- Creating EC2 Instance with network configuration

## Conclusion

This learning project has provided hands-on experience with Terraform fundamentals, AWS networking, and infrastructure-as-code principles. The ability to define and manage cloud infrastructure through code is powerful and essential for modern cloud engineering.
