# AWS Infrastructure using Terraform (IAM + VPC)

This project provisions a complete AWS infrastructure using Terraform with a modular design.

---

## 🧩 Project Modules

### 1️⃣ IAM Module

Creates and manages IAM users, groups, and permissions.

#### Resources:
- IAM Group: `developers`
- IAM Users:
  - user1
  - user2
  - user3
  - user4
  - user5
  - user6

#### Attached Policies:
- AmazonS3FullAccess
- AmazonEC2FullAccess
- AmazonEKSClusterPolicy
- AmazonRDSReadOnlyAccess
- AmazonDynamoDBReadOnlyAccess

All users are added to the `developers` group to follow AWS IAM best practices.

---

### 2️⃣ Network Module (VPC)

Creates a secure and scalable network architecture.

#### VPC
- CIDR Block: `10.0.0.0/16`
- DNS Enabled
- Region: `us-east-1`

#### Subnets
- Public Subnet: `10.0.1.0/24` (us-east-1a)
- Private Subnet 1: `10.0.2.0/24` (us-east-1a)
- Private Subnet 2: `10.0.3.0/24` (us-east-1b)

#### Networking Components
- Internet Gateway
- Elastic IP
- NAT Gateway
- Public Route Table → Internet Gateway
- Private Route Table → NAT Gateway

---

## 📤 Outputs
- vpc_id
- public_subnet_id
- private_subnet_ids
- iam_group_name
- iam_users
- nat_gateway_id
- internet_gateway_id

---

## 🚀 Usage

```bash
terraform init
terraform plan
terraform apply
