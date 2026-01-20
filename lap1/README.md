# AWS VPC Network Infrastructure using Terraform

This project uses **Terraform** to provision a complete and secure **AWS VPC networking setup** following AWS best practices.

---

## 🏗️ Infrastructure Overview

The Terraform configuration creates the following resources:

### 1️⃣ VPC
- CIDR Block: `10.0.0.0/16`
- DNS Support: Enabled
- DNS Hostnames: Enabled
- Region: `us-east-1`

---

### 2️⃣ Subnets

#### Public Subnet
- CIDR: `10.0.1.0/24`
- Availability Zone: `us-east-1a`
- Auto-assign Public IPs: Enabled
- Purpose: Hosts public resources like NAT Gateway or Load Balancers

#### Private Subnets (2)
- Private Subnet 1:
  - CIDR: `10.0.2.0/24`
  - AZ: `us-east-1a`
- Private Subnet 2:
  - CIDR: `10.0.3.0/24`
  - AZ: `us-east-1b`
- Purpose: Hosts private resources such as application servers or databases

---

### 3️⃣ Internet Gateway
- Attached to the VPC
- Allows public subnets to access the internet

---

### 4️⃣ NAT Gateway
- Deployed in the Public Subnet
- Associated with an Elastic IP
- Enables outbound internet access for private subnets without exposing them publicly

---

### 5️⃣ Elastic IP
- Dedicated Elastic IP attached to the NAT Gateway

---

### 6️⃣ Route Tables

#### Public Route Table
- Route: `0.0.0.0/0` → Internet Gateway
- Associated with the Public Subnet

#### Private Route Table
- Route: `0.0.0.0/0` → NAT Gateway
- Associated with both Private Subnets

---

## 🔗 Route Table Associations
- Public subnet → Public route table
- Private subnets → Private route table

---

## 📤 Outputs

After applying the configuration, Terraform will output:

- `vpc_id`  
- `public_subnet_id`  
- `private_subnet_ids`

These outputs can be reused in other modules such as EC2, EKS, RDS, or Load Balancers.

---

## 🚀 How to Use

```bash
terraform init
terraform plan
terraform apply
