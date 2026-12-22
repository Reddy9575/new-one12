
data "aws_availability_zones" "available" {
  state = "available"
}

module "vpc" {
  source       = "./modules/vpc"
  vpc_cidr     = var.vpc_cidr
  project_name = var.project_name
}

module "subnets" {
  source = "./modules/subnets"

  vpc_id = module.vpc.vpc_id

  availability_zones = slice(
    data.aws_availability_zones.available.names,
    0,
    2
  )

  public_cidrs  = var.public_cidrs
  private_cidrs = var.private_cidrs
  project_name  = var.project_name
}

module "gateways" {
  source = "./modules/gateways"

  vpc_id           = module.vpc.vpc_id
  public_subnet_id = module.subnets.public_subnet_ids[0]
  project_name     = var.project_name
}

module "routes" {
  source = "./modules/routes"

  vpc_id             = module.vpc.vpc_id
  igw_id             = module.gateways.igw_id
  nat_gateway_id     = module.gateways.nat_gateway_id
  public_subnet_ids  = module.subnets.public_subnet_ids
  private_subnet_ids = module.subnets.private_subnet_ids
  project_name       = var.project_name
}

