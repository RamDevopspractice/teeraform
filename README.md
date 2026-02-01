# AWS EKS Cluster with Modules - Terraform Configuration

This Terraform configuration creates a complete EKS cluster setup on AWS using a modular architecture.

## Directory Structure

```
terraform-eks/
├── main.tf                 # Root module configuration
├── variables.tf            # Root module variables
├── outputs.tf              # Root module outputs
├── terraform.tfvars        # Variable values
├── modules/
│   ├── vpc/
│   │   ├── main.tf         # VPC resources
│   │   ├── variables.tf    # VPC variables
│   │   └── outputs.tf      # VPC outputs
│   ├── iam/
│   │   ├── main.tf         # IAM resources
│   │   ├── variables.tf    # IAM variables
│   │   └── outputs.tf      # IAM outputs
│   └── eks/
│       ├── main.tf         # EKS cluster and node group
│       ├── variables.tf    # EKS variables
│       └── outputs.tf      # EKS outputs
└── README.md               # This file
```

## Module Architecture

### VPC Module (`modules/vpc/`)
- VPC with configurable CIDR blocks
- Public and private subnets across multiple AZs
- Internet Gateway and NAT Gateways
- Route tables and associations
- Security groups for cluster and worker nodes

### IAM Module (`modules/iam/`)
- EKS cluster IAM role with required policies
- Worker node IAM role with necessary permissions
- Instance profile for EC2 nodes

### EKS Module (`modules/eks/`)
- EKS cluster with configurable Kubernetes version
- Managed node group with auto-scaling
- OIDC provider for IRSA (IAM Roles for Service Accounts)

## Prerequisites

1. AWS Account with appropriate permissions
2. Terraform >= 1.0
3. AWS CLI configured with credentials
4. kubectl installed

## Usage

### Initialize Terraform
```bash
terraform init
```

### Review Configuration
```bash
terraform plan
```

### Apply Configuration
```bash
terraform apply
```

### Configure kubectl
```bash
aws eks update-kubeconfig --region us-east-1 --name my-eks-cluster
```

### Verify Cluster
```bash
kubectl get nodes
kubectl get pods -A
```

### Destroy Resources
```bash
terraform destroy
```

## Customization

Edit `terraform.tfvars` to customize:

- **Cluster Name** - `cluster_name`
- **Region** - `aws_region`
- **Kubernetes Version** - `kubernetes_version`
- **Node Count** - `desired_size`, `min_size`, `max_size`
- **Instance Types** - `instance_types`
- **Network CIDR** - `vpc_cidr`, `public_subnet_cidrs`, `private_subnet_cidrs`

## Module Reusability

This modular structure allows you to:
- Reuse modules across different projects
- Create multiple clusters with shared or separate infrastructure
- Easily maintain and test individual components

Example: Using modules in another configuration:
```hcl
module "staging_eks" {
  source = "./modules/eks"
  
  cluster_name = "staging-cluster"
  # ... other variables
}

module "production_eks" {
  source = "./modules/eks"
  
  cluster_name = "production-cluster"
  # ... other variables
}
```

## Cost Considerations

- EKS Cluster: $0.10/hour
- EC2 Instances: Based on instance type and region
- Data Transfer: NAT Gateway charges for outbound traffic
- Storage: EBS volumes

## Security Best Practices

1. Restrict API endpoint access via `cluster_endpoint_public_access_cidrs`
2. Use IAM roles for pod-to-pod authentication
3. Implement network policies for security
4. Regular Kubernetes version updates
5. Enable audit logging

## Troubleshooting

### Module Not Found
Ensure you're in the root directory when running terraform commands.

### State Management
To use remote state, add a backend configuration:
```hcl
terraform {
  backend "s3" {
    bucket = "your-state-bucket"
    key    = "eks/terraform.tfstate"
    region = "us-east-1"
  }
}
```

## Additional Resources

- [Terraform AWS Provider](https://registry.terraform.io/providers/hashicorp/aws/latest)
- [EKS Documentation](https://docs.aws.amazon.com/eks/)
- [Kubernetes Documentation](https://kubernetes.io/docs/)
