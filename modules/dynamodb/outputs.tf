output "table_name" {
  value = aws_dynamodb_table.users_table.name
}

output "table_arn" {
  value = aws_dynamodb_table.users_table.arn
}