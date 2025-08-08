
module "network" {
  source = "../modules/network"

  env = var.env
}

module "alb" {
  source = "../modules/alb"
  vpc_id = module.network.vpc_id
  env = var.env
}

module "ecs" {
  source = "../modules/ecs"

  vpc_id = module.network.vpc_id
  env    = var.env
}

module "rds" {
  source = "../modules/rds"

  vpc_id = module.network.vpc_id
  env    = var.env
}
