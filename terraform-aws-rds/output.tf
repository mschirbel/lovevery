output "db_instance_id" {
  description = "RDS instance identifier"
  value       = module.lovevery_rds.db_instance_identifier
}

output "db_instance_arn" {
  description = "RDS instance ARN"
  value       = module.lovevery_rds.db_instance_arn
}

output "endpoint" {
  description = "Writer endpoint (hostname:port)"
  value       = module.lovevery_rds.db_instance_endpoint
}

output "address" {
  description = "Writer endpoint hostname"
  value       = module.lovevery_rds.db_instance_address
}

output "port" {
  description = "Database port"
  value       = module.lovevery_rds.db_instance_port
}

output "master_user_secret_arn" {
  description = "ARN of the AWS Secrets Manager secret for the master user (when managed)"
  value       = try(module.lovevery_rds.master_user_secret_arn, null)
}
