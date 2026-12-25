variable "aws_region" {
  description = "AWS region for ECR"
  type        = string
  default     = "ap-south-1"
}

variable "repository_name" {
  description = "Private ECR repository name"
  type        = string
  default     = "eks-monitoring-app"
}