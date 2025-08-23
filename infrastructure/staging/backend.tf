terraform {
  backend "s3" {
    bucket         = "sample-modular-terraform-state" 
    key            = "staging/terraform.tfstate"
    region         = "eu-central-1"
    dynamodb_table = "sample-modular-terraform-state_lock_table"
    encrypt        = true
  }
}
