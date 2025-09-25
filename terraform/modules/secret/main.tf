resource "aws_secretsmanager_secret" "database_credentials" {
  name        = "${var.project_name}-${var.environment}-database-credentials"
  description = "Database credentials for WordPress"
  
  recovery_window_in_days = var.environment == "prod" ? 30 : 0
  
  tags = {
    Environment = var.environment
    Application = "wordpress"
    ManagedBy   = "terraform"
  }
}

resource "aws_secretsmanager_secret_version" "database_credentials" {
  secret_id = aws_secretsmanager_secret.database_credentials.id
  secret_string = jsonencode({
    username = var.db_username
    password = random_password.db_password.result
    host     = var.db_endpoint
    port     = var.db_port
    dbname   = var.db_name
    engine   = "mysql"
  })

  lifecycle {
    ignore_changes = [secret_string]
  }
}

resource "aws_secretsmanager_secret" "wordpress_credentials" {
  name        = "${var.project_name}-${var.environment}-wordpress-credentials"
  description = "WordPress admin credentials"
  
  recovery_window_in_days = var.environment == "prod" ? 30 : 0
  
  tags = {
    Environment = var.environment
    Application = "wordpress"
    ManagedBy   = "terraform"
  }
}

resource "aws_secretsmanager_secret_version" "wordpress_credentials" {
  secret_id = aws_secretsmanager_secret.wordpress_credentials.id
  secret_string = jsonencode({
    admin_user     = var.wp_admin_user
    admin_password = random_password.wp_admin_password.result
    admin_email    = var.wp_admin_email
    site_title     = "${var.project_name} WordPress Site"
  })

  lifecycle {
    ignore_changes = [secret_string]
  }
}

resource "aws_secretsmanager_secret" "wordpress_salts" {
  name        = "${var.project_name}-${var.environment}-wordpress-salts"
  description = "WordPress security salts and keys"
  
  recovery_window_in_days = var.environment == "prod" ? 30 : 0
  
  tags = {
    Environment = var.environment
    Application = "wordpress"
    ManagedBy   = "terraform"
  }
}

resource "aws_secretsmanager_secret_version" "wordpress_salts" {
  secret_id = aws_secretsmanager_secret.wordpress_salts.id
  secret_string = jsonencode({
    auth_key         = random_password.auth_key.result
    secure_auth_key  = random_password.secure_auth_key.result
    logged_in_key    = random_password.logged_in_key.result
    nonce_key        = random_password.nonce_key.result
    auth_salt        = random_password.auth_salt.result
    secure_auth_salt = random_password.secure_auth_salt.result
    logged_in_salt   = random_password.logged_in_salt.result
    nonce_salt       = random_password.nonce_salt.result
  })
}

resource "random_password" "db_password" {
  length  = 32
  special = true
  upper   = true
  lower   = true
  numeric = true
  
  # Exclude characters that might cause issues in URLs or shell commands
  override_special = "!#$%&*+-=?^_`{|}~"
}

resource "random_password" "wp_admin_password" {
  length  = 24
  special = true
  upper   = true
  lower   = true
  numeric = true
  
  override_special = "!#$%&*+-=?^_`{|}~"
}

resource "random_password" "auth_key" {
  length  = 64
  special = true
}

resource "random_password" "secure_auth_key" {
  length  = 64
  special = true
}

resource "random_password" "logged_in_key" {
  length  = 64
  special = true
}

resource "random_password" "nonce_key" {
  length  = 64
  special = true
}

resource "random_password" "auth_salt" {
  length  = 64
  special = true
}

resource "random_password" "secure_auth_salt" {
  length  = 64
  special = true
}

resource "random_password" "logged_in_salt" {
  length  = 64
  special = true
}

resource "random_password" "nonce_salt" {
  length  = 64
  special = true
}

resource "aws_kms_key" "secrets_key" {
  count = var.environment == "prod" ? 1 : 0
  
  description = "KMS key for ${var.project_name} production secrets"
  
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        }
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "Allow use of the key for Secrets Manager"
        Effect = "Allow"
        Principal = {
          Service = "secretsmanager.amazonaws.com"
        }
        Action = [
          "kms:Decrypt",
          "kms:GenerateDataKey"
        ]
        Resource = "*"
      }
    ]
  })
  
  tags = {
    Name        = "${var.project_name}-${var.environment}-secrets-key"
    Environment = var.environment
  }
}

resource "aws_kms_alias" "secrets_key" {
  count = var.environment == "prod" ? 1 : 0
  
  name          = "alias/${var.project_name}-${var.environment}-secrets"
  target_key_id = aws_kms_key.secrets_key[0].key_id
}
