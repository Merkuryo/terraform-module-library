terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}

provider "aws" {
  region = var.aws_region
  default_tags {
    tags = {
      Project     = var.project_name
      ManagedBy   = "terraform"
      Repository  = "terraform-module-library"
    }
  }
}

module "vpc" {
  source = "../../modules/vpc"

  name        = var.project_name
  environment = var.environment

  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["${var.aws_region}a", "${var.aws_region}b"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24"]

  enable_nat_gateway = true
  single_nat_gateway = var.environment != "production"  # Save cost in non-prod
}

module "app" {
  source = "../../modules/ecs"

  name        = var.project_name
  environment = var.environment
  vpc_id      = module.vpc.vpc_id

  private_subnet_ids = module.vpc.private_subnet_ids
  public_subnet_ids  = module.vpc.public_subnet_ids

  container_image = var.container_image
  container_port  = 8080
  task_cpu        = 256
  task_memory     = 512

  enable_load_balancer = true
  use_spot             = var.environment != "production"
}

module "database" {
  source = "../../modules/rds"

  name        = var.project_name
  environment = var.environment
  vpc_id      = module.vpc.vpc_id
  subnet_ids  = module.vpc.private_subnet_ids

  allowed_security_group_ids = [module.app.task_role_arn]  # adjust to SG ID

  database_name   = replace(var.project_name, "-", "_")
  master_password = var.db_password

  multi_az              = var.environment == "production"
  deletion_protection   = var.environment == "production"
  backup_retention_days = var.environment == "production" ? 30 : 3
}

variable "aws_region"      { type = string; default = "eu-west-1" }
variable "project_name"    { type = string; default = "myapp" }
variable "environment"     { type = string; default = "dev" }
variable "container_image" { type = string }
variable "db_password"     { type = string; sensitive = true }

output "alb_dns_name"    { value = module.app.alb_dns_name }
output "db_endpoint"     { value = module.database.db_instance_endpoint }
output "vpc_id"          { value = module.vpc.vpc_id }
