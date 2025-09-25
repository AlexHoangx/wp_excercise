output "database_secret_arn" {
  description = "ARN of the database credentials secret"
  value       = aws_secretsmanager_secret.database_credentials.arn
}

output "database_secret_name" {
  description = "Name of the database credentials secret"
  value       = aws_secretsmanager_secret.database_credentials.name
}

output "wordpress_secret_arn" {
  description = "ARN of the WordPress credentials secret"
  value       = aws_secretsmanager_secret.wordpress_credentials.arn
}

output "wordpress_secret_name" {
  description = "Name of the WordPress credentials secret"
  value       = aws_secretsmanager_secret.wordpress_credentials.name
}

output "wordpress_salts_secret_arn" {
  description = "ARN of the WordPress salts secret"
  value       = aws_secretsmanager_secret.wordpress_salts.arn
}

output "wordpress_salts_secret_name" {
  description = "Name of the WordPress salts secret"
  value       = aws_secretsmanager_secret.wordpress_salts.name
}

output "kms_key_arn" {
  description = "ARN of the KMS key for secrets encryption"
  value       = var.environment == "prod" ? aws_kms_key.secrets_key[0].arn : null
}

output "database_password" {
  description = "Generated database password"
  value       = random_password.db_password.result
  sensitive   = true
}

output "wp_admin_password" {
  description = "Generated WordPress admin password"
  value       = random_password.wp_admin_password.result
  sensitive   = true
}
