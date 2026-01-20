variable "aws_region" {
  type = string
  default = "us-east-1"
}

variable "vpc_cidr" {
  type = string
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  type = string
  default = "lap2-vpc"
}

variable "public_subnet_cidr" {
  type = string
  default = "10.0.1.0/24"
}
variable "private_subnet_cidrs" {
  type = list(string)
  default     = [
    "10.0.2.0/24",
    "10.0.3.0/24"
  ]
}
variable "availability_zones" {
  type        = list(string)
  default     = ["us-east-1a","us-east-1b"]
}
variable "iam_group_name" {
  type = string
  default = "developers"
}

variable "iam_users" {
  type = list(string)
  default = [
    "user1",
    "user2",
    "user3",
    "user4",
    "user5",
    "user6"
  ]
}

