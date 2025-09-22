module "lovevery_rds" {
  source  = "terraform-aws-modules/rds/aws"
  version = "~> 6.0"

  identifier = var.identifier

  # Engine & versioning
  engine         = var.engine
  engine_version = var.engine_version
  family         = var.family               # e.g., "postgres16"
  instance_class = var.instance_class

  # Storage
  allocated_storage     = var.allocated_storage
  max_allocated_storage = var.max_allocated_storage
  storage_type          = var.storage_type
  storage_encrypted     = var.storage_encrypted
  kms_key_id            = var.kms_key_id

  # Networking
  vpc_security_group_ids = var.vpc_security_group_ids
  publicly_accessible    = var.publicly_accessible
  multi_az               = var.multi_az
  port                   = var.port

  # Subnets / subnet group
  create_db_subnet_group = var.create_db_subnet_group
  subnet_ids             = var.subnet_ids
  db_subnet_group_name   = var.db_subnet_group_name

  # Credentials
  db_name  = var.db_name
  username = var.username

  # Prefer AWS-managed secret for the master password
  manage_master_user_password = var.manage_master_user_password
  password                    = var.manage_master_user_password ? null : var.password

  # Backups & maintenance
  backup_retention_period = var.backup_retention_period
  backup_window           = var.backup_window
  maintenance_window      = var.maintenance_window
  deletion_protection     = var.deletion_protection
  skip_final_snapshot     = var.skip_final_snapshot
  copy_tags_to_snapshot   = true

  # Observability / security options
  performance_insights_enabled           = var.performance_insights_enabled
  monitoring_interval                    = var.monitoring_interval
  create_monitoring_role                 = var.create_monitoring_role
  monitoring_role_name                   = var.monitoring_role_name
  iam_database_authentication_enabled    = var.iam_database_authentication_enabled

  # Apply timing
  apply_immediately = var.apply_immediately

  tags = merge(
    { Project = "lovevery" },
    var.tags
  )
}
