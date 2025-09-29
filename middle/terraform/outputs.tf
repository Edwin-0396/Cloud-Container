output "cluster_name" {
  value = aws_ecs_cluster.this.name
}

output "autoscaling_group_name" {
  value = aws_autoscaling_group.ecs.name
}

output "service_url" {
  value = module.ecs_service.service_url
}

output "httpd_service_target_group_arn" {
  value = module.ecs_service.target_group_arn
}
