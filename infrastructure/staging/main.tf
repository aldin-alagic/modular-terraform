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

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"]
}


module "staging_server" {
  source = "../../modules/compute/ec2"

  ami           = data.aws_ami.ubuntu.id
  instance_type = "t3.micro"
}