provider "aws" {
  region = "ap-south-1"
}

module "iam" {
  source     = "../../modules/iam"
  group_name = "dev-developers"
  users      = ["dev-user1", "dev-user2"]
}
