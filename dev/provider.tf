provider "aws" {
  region  = "ap-northeast-1"
  profile = "terraform"

  assume_role {
   role_arn  = "arn:aws:iam::772074703331:role/terraform-role"
   session_name = "TerraformSession"
  }
}