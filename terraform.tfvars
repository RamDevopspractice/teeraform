aws_region                        = "us-east-1"
cluster_name                      = "my-eks-cluster"
kubernetes_version                = "1.31"
vpc_cidr                           = "10.0.0.0/16"
public_subnet_cidrs               = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs              = ["10.0.10.0/24", "10.0.11.0/24"]
desired_size                       = 1
min_size                           = 1
max_size                           = 2
instance_types                     = ["t3.micro"]
disk_size                          = 20
cluster_endpoint_public_access_cidrs = ["0.0.0.0/0"]

common_tags = {
  Environment = "development"
  Project     = "eks-cluster"
  Terraform   = "true"
  CreatedAt   = "2026-02-01"
}
