
terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket       = "eks-monitoring-terraform-state-310139746442"
    key          = "eks/terraform.tfstate"
    region       = "ap-south-1"
    use_lockfile = true
  }
}
