variable "name"        { type = string }
variable "environment" { type = string }
variable "vpc_id"      { type = string }
variable "subnet_ids"  { type = list(string); description = "Private subnet IDs" }

variable "allowed_security_group_ids" {
  type        = list(string)
  description = "Security group IDs allowed to connect (e.g. ECS tasks)"
}

variable "engine_version"   { type = string; default = "16.2" }
variable "instance_class"   { type = string; default = "db.t4g.micro" }
variable "allocated_storage" { type = number; default = 20 }
variable "max_allocated_storage" { type = number; default = 100; description = "Max storage for autoscaling" }

variable "database_name"    { type = string }
variable "master_username"  { type = string; default = "dbadmin" }
variable "master_password"  { type = string; sensitive = true }
variable "kms_key_id"       { type = string; default = null }

variable "multi_az"               { type = bool;   default = false }
variable "deletion_protection"    { type = bool;   default = true }
variable "backup_retention_days"  { type = number; default = 7 }
variable "enable_performance_insights" { type = bool; default = true }

variable "tags" { type = map(string); default = {} }
