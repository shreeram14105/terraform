variable "group_name" {
  description = "IAM group name"
  type        = string
}

variable "users" {
  description = "List of IAM users"
  type        = list(string)
}
