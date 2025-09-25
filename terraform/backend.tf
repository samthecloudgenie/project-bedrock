terraform {
  backend "s3" {
    bucket = "innovatemart-terraform-state-s7"
    key    = "project-bedrock/terraform.tfstate"
    region = "eu-west-2"
    encrypt = true
  }
}
