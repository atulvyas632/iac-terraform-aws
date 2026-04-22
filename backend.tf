terraform {
  backend "s3" {
    bucket         = "tf-state-devops-portfolio-atulvyas"
    key            = "infrastructure/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "terraform-locks"
    encrypt        = true
  }
}
