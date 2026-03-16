resource "aws_iam_role" "lambda_exec_role" {
  name = "mp-lambda-crud-exec-role"

  assume_role_policy = jsonencode({
    Version   = "2012-10-17"
    Statement = [
      {
        Action    = "sts:AssumeRole"
        Effect    = "Allow"
        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

resource "aws_iam_policy" "lambda_policy" {
  name = "mp-lambda-crud-policy"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = ["logs:*"]
        Effect = "Allow"
        Resource = "*"
      },
      {
        Action = [
          "dynamodb:PutItem",
          "dynamodb:GetItem",
          "dynamodb:UpdateItem",
          "dynamodb:DeleteItem",
          "dynamodb:Scan",
          "dynamodb:Query",
          "dynamodb:DescribeTable"
        ]
        Effect = "Allow"
        Resource = var.dynamodb_table_arn
      }
    ]
  })
}

# Attach Policies to Role
resource "aws_iam_role_policy_attachment" "lambda_dynamodb_policy_attach" {
  role       = aws_iam_role.lambda_exec_role.name
  policy_arn = aws_iam_policy.lambda_policy.arn
}

resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  role       = aws_iam_role.lambda_exec_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

# Common dependencies layer
resource "aws_lambda_layer_version" "common_layer" {
  filename                = var.layer_filename
  layer_name              = var.layer_name
  description             = "Common dependencies for lambda functions of the mini project"
  compatible_runtimes     = [var.runtime]

  compatible_architectures = ["x86_64", arm64]
}

# Lambda Function
resource "aws_lambda_function" "GET_method" {
  function_name = var.function_name_get
  handler       = var.handler_get
  runtime       = var.runtime
  role          = aws_iam_role.lambda_exec_role.arn
  filename      = var.zip_filename_get
  timeout       = 10

  layers        = [aws_lambda_layer_version.common_layer.arn]

  environment {
    variables = {
      USER_TABLE = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "POST_method" {
  function_name = var.function_name_post
  handler       = var.handler_post
  runtime       = var.runtime
  role          = aws_iam_role.lambda_exec_role.arn
  filename      = var.zip_filename_post
  timeout       = 10

  layers        = [aws_lambda_layer_version.common_layer.arn]

  environment {
    variables = {
      USER_TABLE = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "PUT_method" {
  function_name = var.function_name_put
  handler       = var.handler_put
  runtime       = var.runtime
  role          = aws_iam_role.lambda_exec_role.arn
  filename      = var.zip_filename_put
  timeout       = 10

  layers        = [aws_lambda_layer_version.common_layer.arn]

  environment {
    variables = {
      USER_TABLE = var.dynamodb_table_name
    }
  }
}

resource "aws_lambda_function" "DELETE_method" {
  function_name = var.function_name_delete
  handler       = var.handler_delete
  runtime       = var.runtime
  role          = aws_iam_role.lambda_exec_role.arn
  filename      = var.zip_filename_delete
  timeout       = 10

  layers        = [aws_lambda_layer_version.common_layer.arn]

  environment {
    variables = {
      USER_TABLE = var.dynamodb_table_name
    }
  }
}


























