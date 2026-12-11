# AWS Infrastructure Provisioning using Terraform

## Project Overview

This project demonstrates Infrastructure as Code (IaC) using Terraform to define and provision AWS infrastructure.

Terraform is used to manage AWS resources through reusable configuration files instead of creating each resource manually through the AWS Management Console.

The project includes configuration for an AWS VPC, subnets, an Internet Gateway, route tables, a security group, and an EC2 instance.

## Technologies Used

- **AWS** – Cloud infrastructure
- **Terraform** – Infrastructure as Code
- **AWS EC2** – Virtual machine
- **AWS VPC** – Virtual private cloud networking
- **AWS Security Groups** – Network access control
- **Linux** – Command-line environment

## AWS Architecture

```text
                 AWS Cloud
                     |
                     v
                Custom VPC
                10.0.0.0/16
                     |
          +----------+----------+
          |                     |
          v                     v
     Public Subnet         Private Subnet
      10.0.2.0/24           10.0.1.0/24
          |
          v
    Route Table
          |
          v
   Internet Gateway

   Additional Resources:
   - EC2 Instance
   - Security Group
```

## Project Structure

```text
terraform-aws-infra/
│
├── main.tf
├── provider.tf
├── vpc.tf
├── security-group.tf
├── outputs.tf
└── README.md
```

## Infrastructure Components

### 1. AWS Provider

- Configured the HashiCorp AWS provider.
- Selected AWS Mumbai region (`ap-south-1`).

### 2. Virtual Private Cloud (VPC)

- Created a custom VPC.
- Configured CIDR block `10.0.0.0/16`.

### 3. Subnets

Configured two subnets:

- Public subnet: `10.0.2.0/24`
- Private subnet: `10.0.1.0/24`

Both subnets are configured in Availability Zone `ap-south-1a`.

### 4. Internet Gateway and Route Table

- Created an Internet Gateway for the VPC.
- Configured a route table with a default route (`0.0.0.0/0`) through the Internet Gateway.
- Associated the route table with the public subnet.

### 5. Security Group

Configured inbound and outbound rules:

- HTTP – TCP port 80
- SSH – TCP port 22
- Outbound traffic – All traffic

### 6. EC2 Instance

- Configured an EC2 instance using Terraform.
- Selected the `t3.xlarge` instance type.
- Configured an AMI and EC2 key pair.

## How to Run the Project

### Prerequisites

- AWS account
- AWS CLI
- Terraform installed
- AWS credentials configured
- An existing EC2 key pair matching the configured key name

### Step 1: Clone the Repository

```bash
git clone https://github.com/aanush734-netizen/terraform-aws-infra.git

cd terraform-aws-infra
```

### Step 2: Configure AWS Credentials

```bash
aws configure
```

Provide your AWS access key, secret key, and default region.

Never upload AWS access keys or secret keys to GitHub.

### Step 3: Initialize Terraform

```bash
terraform init
```

### Step 4: Validate Configuration

```bash
terraform validate
```

### Step 5: Review Infrastructure Plan

```bash
terraform plan
```

### Step 6: Create AWS Infrastructure

```bash
terraform apply
```

Review the plan and confirm when prompted.

### Step 7: View Terraform Outputs

```bash
terraform output
```

### Step 8: Destroy Infrastructure

```bash
terraform destroy
```

Use this command when the infrastructure is no longer required, after confirming that it is safe to delete.

## Key Learnings

- Understanding Infrastructure as Code.
- Writing Terraform configuration files.
- Configuring the AWS provider.
- Creating VPC and subnet resources.
- Configuring Internet Gateways and route tables.
- Managing AWS security groups.
- Provisioning EC2 instances using Terraform.
- Understanding Terraform workflow: init, validate, plan, apply, and destroy.

## Author

**Anush A**

- GitHub: https://github.com/aanush734-netizen
- LinkedIn: https://linkedin.com/in/anush-a-4a7551257

This project was developed as part of my hands-on learning in AWS Cloud and DevOps engineering.
