resource "aws_ssm_parameter" "wordpress_site_url" {
  name  = "/${var.project_name}/${var.environment}/wordpress/site_url"
  type  = "String"
  value = var.site_url

  tags = {
    Environment = var.environment
    Application = "wordpress"
  }
}

resource "aws_ssm_parameter" "php_memory_limit" {
  name  = "/${var.project_name}/${var.environment}/php/memory_limit"
  type  = "String"
  value = var.php_memory_limit

  tags = {
    Environment = var.environment
    Application = "wordpress"
  }
}

resource "aws_ssm_parameter" "nginx_worker_processes" {
  name  = "/${var.project_name}/${var.environment}/nginx/worker_processes"
  type  = "String"
  value = var.nginx_worker_processes

  tags = {
    Environment = var.environment
    Application = "wordpress"
  }
}

resource "aws_ssm_parameter" "database_password" {
  name  = "/${var.project_name}/${var.environment}/database/password"
  type  = "SecureString"
  value = var.database_password
  
  tags = {
    Environment = var.environment
    Application = "wordpress"
  }
}