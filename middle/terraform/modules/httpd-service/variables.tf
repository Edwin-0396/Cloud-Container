variable "cluster_name" {
  type = string
}

variable "family_name" {
  type    = string
  default = "httpd-task"
}

variable "container_name" {
  type    = string
  default = "httpd-demo"
}

variable "image_uri" {
  type    = string
  default = "httpd:latest"
}

variable "container_port" {
  type    = number
  default = 80
}

variable "desired_count" {
  type    = number
  default = 15
}

variable "capacity_provider" {
  type = string
}

variable "load_balancer_type" {
  type    = string
  default = "application"
}

variable "lb_security_group_id" {
  type        = string
  description = "Security group to attach to the load balancer"
  default     = null
}

variable "vpc_id" {
  type = string
}

variable "public_subnet_ids" {
  type = list(string)
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "aws_region" {
  type = string
}

variable "service_name" {
  type    = string
  default = "httpd-service"
}

variable "enable_autoscaling" {
  type    = bool
  default = false
}

variable "namespace_name" {
  type    = string
  default = "cluster.local"
}

variable "namespace_id" {
  type      = string
  default   = null
  sensitive = false
}

variable "create_namespace" {
  type    = bool
  default = false
}

variable "health_check_path" {
  type    = string
  default = "/"
}
