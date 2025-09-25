data "aws_region" "current" {}

data "aws_caller_identity" "current" {}

data "aws_availability_zones" "available" {
  state = "available"
}

locals {
  efs_id = aws_efs_file_system.wordpress.id
}

module "compute" {
  source = "./modules/compute"

  project_name           = var.project_name
  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  private_subnet_ids    = module.vpc.private_subnet_ids
  ec2_security_group_id = module.security.ec2_security_group_id
  iam_instance_profile_name = module.security.ec2_instance_profile_name
  target_group_arn      = module.loadbalancer.target_group_arn
  
  instance_type    = var.instance_type
  key_name        = var.key_name
  min_size        = var.min_size
  max_size        = var.max_size
  desired_capacity = var.desired_capacity
  
  db_endpoint = module.database.db_endpoint
  db_name     = var.db_name
  db_username = var.db_username
  db_password = var.db_password
  
  efs_id = aws_efs_file_system.wordpress.id
  
  wp_admin_user     = var.wp_admin_user
  wp_admin_password = var.wp_admin_password
  wp_admin_email    = var.wp_admin_email
}

module "loadbalancer" {
  source = "./modules/loadbalancer"

  project_name           = var.project_name
  environment           = var.environment
  vpc_id                = module.vpc.vpc_id
  public_subnet_ids     = module.vpc.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id
  
  ssl_certificate_arn   = var.ssl_certificate_arn
  domain_name          = var.domain_name
  hosted_zone_id       = var.hosted_zone_id
}