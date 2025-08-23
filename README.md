# Modular Terraform

## Setup

This repository uses a two-step setup:

1. **Init** folder — bootstraps remote state (S3 bucket + DynamoDB lock table).  
2. **Infrastructure** folder — contains the actual infrastructure code, which uses the remote backend.

Prerequisites

- Terraform 1.2 or newer
- AWS CLI authenticated to the correct account
- Required permissions for S3 and DynamoDB

---

1. Bootstrap Remote State

Navigate to the `init` folder and initialize Terraform:

```bash
cd init
terraform init
```

2. Setup required resources

Add S3 bucket and DynamoDB table resources to the AWS account you are using. After that import them using following commands:

```bash
terraform import aws_s3_bucket.sample-modular-terraform-state sample-modular-terraform-state
terraform import aws_dynamodb_table.sample-modular-terraform-state_lock_table sample-modular-terraform-state_lock_table
```

Verify that Terraform recognizes the resources and no changes are needed:

```bash
terraform plan
```
