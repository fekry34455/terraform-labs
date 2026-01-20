resource "aws_iam_group" "developers" {
  name = var.group_name
}

resource "aws_iam_user" "users" {
  for_each = toset(var.users)
  name = each.value
}

resource "aws_iam_group_membership" "developers_membership" {
  name = "developers-membership"
  users = [
    for user in aws_iam_user.users : user.name
  ]

  group = aws_iam_group.developers.name
}

resource "aws_iam_group_policy_attachment" "s3_rw" {
  group      = aws_iam_group.adevelopers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}

resource "aws_iam_group_policy_attachment" "ec2_admin" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEC2FullAccess"
}

resource "aws_iam_group_policy_attachment" "eks_rw" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonEKSClusterPolicy"
}

resource "aws_iam_group_policy_attachment" "dynamo_read" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonDynamoDBReadOnlyAccess"
}

resource "aws_iam_group_policy_attachment" "rds_read" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonRDSReadOnlyAccess"
}

