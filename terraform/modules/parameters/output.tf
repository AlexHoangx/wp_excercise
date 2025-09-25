output "parameter_names" {
  description = "List of parameter names created"
  value = [
    aws_ssm_parameter.wordpress_site_url.name,
    aws_ssm_parameter.php_memory_limit.name,
    aws_ssm_parameter.nginx_worker_processes.name,
    aws_ssm_parameter.database_password.name
  ]
}