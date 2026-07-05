terraform {
  backend "s3" {
    bucket         = "test-bucket-qa-001"
    key            = "qa/terraform.tfstate"
    region         = "ap-northeast-1"
    dynamodb_table = "terraform-locks"
  }
}