output "lambda_arn_get" {
  value = aws_lambda_function.GET_method.arn
  description = "Outputs the ARN of the lambda function for GET method"
}

output "lambda_arn_post" {
  value = aws_lambda_function.POST_method.arn
  description = "Outputs the ARN of the lambda function for POST method"
}

output "lambda_arn_put" {
  value = aws_lambda_function.PUT_method.arn
  description = "Outputs the ARN of the lambda function for PUT method"
}

output "lambda_arn_delete" {
  value = aws_lambda_function.DELETE_method.arn
  description = "Outputs the ARN of the lambda function for DELETE method"
}

output "lambda_name_get" {
  value = aws_lambda_function.GET_method.function_name
  description = "Outputs the name of lambda function"
}

output "lambda_name_post" {
  value = aws_lambda_function.POST_method.function_name
  description = "Outputs the name of lambda function"
}

output "lambda_name_put" {
  value = aws_lambda_function.PUT_method.function_name
  description = "Outputs the name of lambda function"
}

output "lambda_name_delete" {
  value = aws_lambda_function.DELETE_method.function_name
  description = "Outputs the name of lambda function"
}

output "lambda_invoke_arn_get" {
  value = aws_lambda_function.GET_method.invoke_arn
  description = "Outputs the ARN to invoke the lambda function"
}

output "lambda_invoke_arn_post" {
  value = aws_lambda_function.POST_method.invoke_arn
  description = "Outputs the ARN to invoke the lambda function"
}

output "lambda_invoke_arn_put" {
  value = aws_lambda_function.PUT_method.invoke_arn
  description = "Outputs the ARN to invoke the lambda function"
}

output "lambda_invoke_arn_delete" {
  value = aws_lambda_function.DELETE_method.invoke_arn
  description = "Outputs the ARN to invoke the lambda function"
}