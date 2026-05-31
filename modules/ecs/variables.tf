variable "name"        { type = string; description = "Service name" }
variable "environment" { type = string; description = "Environment" }
variable "vpc_id"      { type = string; description = "VPC ID" }

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnet IDs for ECS tasks"
}

variable "public_subnet_ids" {
  type        = list(string)
  default     = []
  description = "Public subnet IDs for the ALB"
}

variable "container_image" { type = string; description = "Docker image URI" }
variable "container_port"  { type = number; default = 8080; description = "Container port" }

variable "task_cpu"    { type = number; default = 256;  description = "Task CPU units (256, 512, 1024, 2048, 4096)" }
variable "task_memory" { type = number; default = 512;  description = "Task memory in MB" }

variable "desired_count"      { type = number; default = 2; description = "Desired task count" }
variable "use_spot"           { type = bool;   default = false; description = "Use FARGATE_SPOT (cheaper, interruptible)" }
variable "enable_load_balancer" { type = bool; default = true; description = "Attach an ALB" }

variable "health_check_path" { type = string; default = "/health"; description = "ALB health check path" }
variable "log_retention_days" { type = number; default = 30; description = "CloudWatch log retention" }

variable "environment_variables" { type = map(string); default = {}; description = "Environment variables" }
variable "secrets"               { type = map(string); default = {}; description = "Secrets (name → SSM/Secrets Manager ARN)" }
variable "health_check"         { type = any; default = null; description = "Container health check config" }
variable "tags"                 { type = map(string); default = {}; description = "Extra tags" }
