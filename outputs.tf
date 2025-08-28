output "ecs_cluster_name" {
  value       = aws_ecs_cluster.nginx.name
  description = "ECS Cluster name"
}

output "service_name" {
  value       = aws_ecs_service.nginx.name
  description = "ECS Service name"
}

output "alb_dns_name" {
  value       = var.enable_alb ? aws_lb.nginx[0].dns_name : null
  description = "ALB DNS name if enabled"
}

output "asg_name" {
  value       = aws_autoscaling_group.ecs.name
  description = "Auto Scaling Group name"
}

output "instance_role_arn" {
  value       = aws_iam_role.ecs_instance_role.arn
  description = "ECS Instance Role ARN"
}

output "task_execution_role_arn" {
  value       = aws_iam_role.ecs_task_execution_role.arn
  description = "ECS Task Execution Role ARN"
}
/*
output "bucket_name" {
  value = aws_s3_bucket.terraform_state.bucket
}

output "bucket_arn" {
  value = aws_s3_bucket.terraform_state.arn
}

*/