output "cluster_id"          { value = aws_ecs_cluster.this.id }
output "cluster_name"        { value = aws_ecs_cluster.this.name }
output "service_name"        { value = aws_ecs_service.this.name }
output "task_definition_arn" { value = aws_ecs_task_definition.this.arn }
output "alb_dns_name"        { value = try(aws_lb.this[0].dns_name, null) }
output "alb_arn"             { value = try(aws_lb.this[0].arn, null) }
output "log_group_name"      { value = aws_cloudwatch_log_group.this.name }
output "task_role_arn"       { value = aws_iam_role.task.arn }
