
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "internet_gateway_id" {
  value = module.subnets.internet_gateway_id
}

output "internet_gateway_name" {
  value = module.subnets.internet_gateway_name
}

output "public_subnet_id" {
  value = module.subnets.public_subnet_id
}

output "private_subnet_ids" {
  value = module.subnets.private_subnet_ids
}

output "nat_gateway_id" {
  value = module.subnets.nat_gateway_id
}

output "nat_eip" {
  value = module.subnets.nat_eip
}

output "public_route_table_id" {
  value = module.subnets.public_route_table_id
}

output "private_route_table_id" {
  value = module.subnets.private_route_table_id
}

output "iam_group_name" {
  value = module.iam.iam_group_name
}

output "iam_users" {
  value = module.iam.iam_users
}

