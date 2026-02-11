provider "aws" {
  region = "ap-south-1"
}

module "iam" {
  source     = "../../modules/iam"
  group_name = "tst-developers"
  users      = ["tst-user1", "tst-user2"]
}
