module "staging_bucket" {
  source = "../../modules/storage/s3"

  bucket_name       = "staging-modular-terraform-bucket"
  force_destroy     = false
  enable_versioning = true
  sse_algorithm     = "AES256"
  tags = {
    Environment = "staging"
    Project     = "modular-terraform-bucket"
    ManagedBy   = "Terraform"
  }

  cors_rules = [
    {
      allowed_methods = ["GET"]
      allowed_origins = ["*"]
      allowed_headers = []
      expose_headers  = []
      max_age_seconds = 0
    }
  ]
}
