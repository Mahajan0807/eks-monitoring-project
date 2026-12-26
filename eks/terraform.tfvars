
aws_region        = "ap-south-1"
cluster_name      = "eks-monitoring-cluster"
kubernetes_version = "1.37"

vpc_cidr = "10.0.0.0/16"

public_subnet_cidrs = [
  "10.0.1.0/24",
  "10.0.2.0/24"
]

node_instance_types = ["t3.medium"]

node_desired_size = 1
node_min_size     = 1
node_max_size     = 1

# REPLACE with your actual public IP before planning.
# Example: ["203.0.113.10/32"]
public_access_cidrs = ["152.59.63.32/32"]
