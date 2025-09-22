variable "identifier" {
  description = "Unique identifier for the DB instance (lowercase, no spaces)"
  type        = string
}

variable "engine" {
  description = "Database engine (e.g., postgres, mysql, mariadb)"
  type        = string
  default     = "postgres"
}

variable "engine_version" {
  description = "Engine version (e.g., 16.3 for Postgres 16)"
  type        = string
  default     = ""
}

variable "family" {
  description = "Parameter group family (e.g., postgres16)"
  type        = string
  default     = "postgres16"
}

variable "instance_class" {
  description = "Instance class (e.g., db.t3.medium)"
  type        = string
  default     = "db.t3.medium"
}

variable "allocated_storage" {
  description = "Initial storage (GiB)"
  type        = number
  default     = 20
}

variable "max_allocated_storage" {
  description = "Autoscaling storage upper bound (GiB). 0 disables autoscaling."
  type        = number
  default     = 100
}

variable "storage_type" {
  description = "Storage type (gp3, gp2, io1)"
  type        = string
  default     = "gp3"
}

variable "storage_encrypted" {
  description = "Encrypt storage at rest"
  type        = bool
  default     = true
}

variable "kms_key_id" {
  description = "KMS key ARN/ID for storage encryption (optional)"
  type        = string
  default     = null
}

variable "vpc_security_group_ids" {
  description = "List of security group IDs to attach to the instance"
  type        = list(string)
  default     = []
}

variable "publicly_accessible" {
  description = "Whether the instance has a public IP"
  type        = bool
  default     = false
}

variable "multi_az" {
  description = "Create a standby in another AZ"
  type        = bool
  default     = true
}

variable "port" {
  description = "Database port"
  type        = number
  default     = 5432
}

variable "create_db_subnet_group" {
  description = "Whether to create a DB subnet group from subnet_ids"
  type        = bool
  default     = true
}

variable "subnet_ids" {
  description = "Subnets for the DB subnet group (private subnets recommended)"
  type        = list(string)
  default     = []
}

variable "db_subnet_group_name" {
  description = "Use an existing DB subnet group name (when create_db_subnet_group=false)"
  type        = string
  default     = null
}

variable "db_name" {
  description = "Initial database name (some engines ignore this after first create)"
  type        = string
  default     = "appdb"
}

variable "username" {
  description = "Master username"
  type        = string
  default     = "app_user"
}

variable "manage_master_user_password" {
  description = "Let AWS manage the master password in Secrets Manager"
  type        = bool
  default     = false
}

variable "password" {
  description = "Master password (only used if manage_master_user_password=false)"
  type        = string
  default     = null
  sensitive   = true
}

variable "backup_retention_period" {
  description = "How many days to retain backups"
  type        = number
  default     = 7
}

variable "backup_window" {
  description = "Preferred backup window (UTC, e.g., 03:00-04:00)"
  type        = string
  default     = "03:00-04:00"
}

variable "maintenance_window" {
  description = "Preferred maintenance window (UTC, e.g., sun:04:00-sun:05:00)"
  type        = string
  default     = "sun:04:00-sun:05:00"
}

variable "deletion_protection" {
  description = "Protect the instance from deletion"
  type        = bool
  default     = true
}

variable "skip_final_snapshot" {
  description = "Skip final snapshot on destroy (unsafe for production)"
  type        = bool
  default     = false
}

variable "performance_insights_enabled" {
  description = "Enable Performance Insights"
  type        = bool
  default     = true
}

variable "monitoring_interval" {
  description = "Enhanced monitoring interval in seconds (0 disables)"
  type        = number
  default     = 0
}

variable "create_monitoring_role" {
  description = "Create IAM role for enhanced monitoring"
  type        = bool
  default     = false
}

variable "monitoring_role_name" {
  description = "Name for the monitoring IAM role (if created)"
  type        = string
  default     = null
}

variable "iam_database_authentication_enabled" {
  description = "Enable IAM DB authentication"
  type        = bool
  default     = false
}

variable "apply_immediately" {
  description = "Apply changes immediately (may cause downtime)"
  type        = bool
  default     = false
}

variable "tags" {
  description = "Additional resource tags"
  type        = map(string)
  default     = {}
}
