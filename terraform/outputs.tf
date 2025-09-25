output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.loadbalancer.alb_dns_name
}

output "alb_zone_id" {
  description = "Zone ID of the Application Load Balancer"
  value       = module.loadbalancer.alb_zone_id
}

output "alb_arn" {
  description = "ARN of the Application Load Balancer"
  value       = module.loadbalancer.alb_arn
}

output "db_endpoint" {
  description = "RDS instance endpoint"
  value       = module.database.db_endpoint
  sensitive   = true
}

output "db_port" {
  description = "RDS instance port"
  value       = module.database.db_port
}

output "auto_scaling_group_name" {
  description = "Name of the Auto Scaling Group"
  value       = module.compute.auto_scaling_group_name
}

output "launch_template_id" {
  description = "ID of the Launch Template"
  value       = module.compute.launch_template_id
}

output "efs_id" {
  description = "EFS file system ID"
  value       = aws_efs_file_system.wordpress.id
}

output "efs_dns_name" {
  description = "EFS DNS name"
  value       = aws_efs_file_system.wordpress.dns_name
}

output "s3_backup_bucket" {
  description = "S3 bucket for backups"
  value       = aws_s3_bucket.wordpress_backups.bucket
}

output "wordpress_url" {
  description = "WordPress site URL"
  value       = "http://${module.loadbalancer.alb_dns_name}"
}

output "wordpress_admin_url" {
  description = "WordPress admin URL"
  value       = "http://${module.loadbalancer.alb_dns_name}/wp-admin"
}

output "security_group_ids" {
  description = "Security group IDs"
  value = {
    alb = module.security.alb_security_group_id
    ec2 = module.security.ec2_security_group_id
    db  = module.security.db_security_group_id
    efs = module.security.efs_security_group_id
  }
}