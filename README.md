# terraform-module-library

Production-ready Terraform modules for AWS infrastructure. Each module follows AWS best practices for security, cost, and maintainability.

## Modules

| Module | Description | Resources |
|--------|-------------|-----------|
| [`vpc`](./modules/vpc/) | VPC with public/private subnets across AZs | VPC, Subnets, IGW, NAT GW, Route Tables |
| [`ecs`](./modules/ecs/) | ECS Fargate cluster + service + ALB | ECS, ALB, Security Groups, IAM |
| [`rds`](./modules/rds/) | RDS PostgreSQL with Multi-AZ and encryption | RDS, Subnet Group, Parameter Group, SG |
| [`s3`](./modules/s3/) | S3 bucket with encryption, versioning, lifecycle | S3, Bucket Policy, Lifecycle |

## Quick start

```hcl
# main.tf
module "vpc" {
  source = "github.com/YOUR_USERNAME/terraform-module-library//modules/vpc"

  name                 = "my-app"
  environment          = "production"
  vpc_cidr             = "10.0.0.0/16"
  availability_zones   = ["eu-west-1a", "eu-west-1b", "eu-west-1c"]
  public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24", "10.0.3.0/24"]
  private_subnet_cidrs = ["10.0.10.0/24", "10.0.11.0/24", "10.0.12.0/24"]

  tags = {
    Team       = "platform"
    CostCenter = "infra"
  }
}
```

See [`examples/complete/`](./examples/complete/) for a full working example.

## Requirements

- Terraform >= 1.5
- AWS provider >= 5.0
- AWS credentials configured (`aws configure` or environment variables)

## Standards applied

- ✅ All resources tagged with `Name`, `Environment`, `ManagedBy=terraform`
- ✅ Encryption at rest enabled by default
- ✅ No public access to databases
- ✅ Security groups follow least-privilege principle
- ✅ Variables validated with `validation` blocks
- ✅ All outputs documented

## Testing

```bash
cd examples/complete
terraform init
terraform plan
# Review plan before applying
terraform apply
```
