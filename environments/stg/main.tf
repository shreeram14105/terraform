provider "aws" {
  region = "ap-south-1"
}

module "iam" {
  source     = "../../modules/iam"
  group_name = "stg-developers"
  users      = ["stg-user1", "stg-user2"]
}
