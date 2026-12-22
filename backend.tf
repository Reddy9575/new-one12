
terraform {
  backend "s3" {
    bucket       = "replace-with-your-unique-vpc-state-bucket"
    key          = "vpc-project/terraform.tfstate"
    region       = "ap-south-1"
    encrypt      = true
    use_lockfile = true
  }
}

