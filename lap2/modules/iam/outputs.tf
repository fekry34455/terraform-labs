output "iam_group_name" {
  value = aws_iam_group.name
}

output "iam_users" {
  value = [
    for user in aws_iam_user.developers.users : user.name
  ]
}

output "iam_group_arn" {
  value = aws_iam_group.developers.arn
}

