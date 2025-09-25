variable "project_name" {
  description = "Project name for resource naming"
  type        = string
}

variable "environment" {
  description = "Environment name"
  type        = string
}

variable "site_url" {
  description = "WordPress site URL"
  type        = string
}

variable "php_memory_limit" {
  description = "PHP memory limit"
  type        = string
  default     = "256M"
}

variable "nginx_worker_processes" {
  description = "Number of Nginx worker processes"
  type        = string
  default     = "auto"
}

variable "database_password" {
  description = "Database password"
  type        = string
  sensitive   = true
}