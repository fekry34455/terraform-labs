module "vpc" {
  source = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

module "subnets" {
  source = "./modules/subnet"

  vpc_id = module.vpc.vpc_id

  public_subnet_cidr = var.public_subnet_cidr
  private_subnet_cidrs = var.private_subnet_cidrs
  azs = var.availability_zones
}

module "iam" {
  source = "./modules/iam"
  group_name = var.iam_group_name
  users = var.iam_users
}

