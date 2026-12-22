
output "vpc_id" {
  value = module.vpc.vpc_id
}

output "public_subnet_ids" {
  value = module.subnets.public_subnet_ids
}

output "private_subnet_ids" {
  value = module.subnets.private_subnet_ids
}

output "internet_gateway_id" {
  value = module.gateways.igw_id
}

output "nat_gateway_id" {
  value = module.gateways.nat_gateway_id
}

output "public_route_table_id" {
  value = module.routes.public_route_table_id
}

output "private_route_table_id" {
  value = module.routes.private_route_table_id
}

