variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "us-east-1"

}
/*
variable "availability_zones" {
  description = "List of availability zones"
  type        = list(string)
  default     = ["us-east-1a", "us-east-1b"]
}
*/

variable "environment" {
  description = "Deployment environment"
  type        = string
  validation {
    condition     = contains(["dev", "stage", "prod"], var.environment)
    error_message = "Environment must be one of: dev, stage, prod"
  }
}

variable "vpc_id" {
  description = "VPC ID for ECS deployment"
  type        = string
}

variable "private_subnet_ids" {
  description = "List of private subnet IDs"
  type        = list(string)
}

variable "public_subnet_ids" {
  description = "List of public subnet IDs"
  type        = list(string)
}

variable "nginx_cpu" {
  description = "CPU units for Nginx task"
  type        = number
  default     = 512
}

variable "nginx_memory" {
  description = "Memory for Nginx task (MB)"
  type        = number
  default     = 1024
}

variable "enable_alb" {
  description = "Whether to enable Application Load Balancer"
  type        = bool
  default     = true
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.medium"
}
/*
# Instance Type
variable "instance_type" {
  description = "The type of instance to create"
  type        = map(string)
  default = {
    dev  = "t3.medium",
    prod = "t2.small"
  }
}
*/
variable "key_name" {
  description = "EC2 key pair name"
  type        = string
  default     = ""
}

variable "min_size" {
  description = "Minimum number of EC2 instances"
  type        = number
  default     = 1
}

variable "max_size" {
  description = "Maximum number of EC2 instances"
  type        = number
  default     = 3
}

variable "desired_capacity" {
  description = "Desired number of EC2 instances"
  type        = number
  default     = 2
}