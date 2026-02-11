resource "aws_iam_group" "group" {
  name = var.group_name
}

resource "aws_iam_user" "users" {
  for_each = toset(var.users)
  name     = each.value
}

resource "aws_iam_user_group_membership" "membership" {
  for_each = aws_iam_user.users

  user = each.value.name
  groups = [
    aws_iam_group.group.name
  ]
}
