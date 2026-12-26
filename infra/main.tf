

terraform {
  backend "s3" {
    bucket       = "eks-monitoring-terraform-state-310139746442"
    key          = "infra/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}

resource "aws_ecr_repository" "app" {
  name                 = var.repository_name
  image_tag_mutability = "IMMUTABLE"

  image_scanning_configuration {
    scan_on_push = true
  }

  force_delete = true

  tags = {
    Project     = "EKS-Monitoring"
    Environment = "Learning"
    ManagedBy   = "Terraform"
  }
}