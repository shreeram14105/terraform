provider "aws" {
  region = "ap-south-1"
}

module "iam" {
  source     = "../../modules/iam"
  group_name = "prd-developers"
  users      = ["prd-user1", "prd-user2"]
}
