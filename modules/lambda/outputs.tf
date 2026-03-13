output "create_lambda" {
  value = aws_lambda_function.create_user
}

output "get_lambda" {
  value = aws_lambda_function.get_user
}

output "update_lambda" {
  value = aws_lambda_function.update_user
}

output "delete_lambda" {
  value = aws_lambda_function.delete_user
}