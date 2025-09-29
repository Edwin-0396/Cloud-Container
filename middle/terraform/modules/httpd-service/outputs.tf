output "service_url" {
  value = aws_lb.this.dns_name != null ? "http://${aws_lb.this.dns_name}" : null
}

output "target_group_arn" {
  value = aws_lb_target_group.this.arn
}
