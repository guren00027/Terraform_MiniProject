resource "aws_iam_role" "lambda_role" {

  name = "user-api-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "lambda.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })

}

resource "aws_iam_role_policy_attachment" "lambda_logs" {

  role       = aws_iam_role.lambda_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"

}

resource "aws_iam_policy" "dynamodb_policy" {

  name = "lambda-dynamodb-access"

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "dynamodb:PutItem",
          "dynamodb:GetItem",
          "dynamodb:DeleteItem",
          "dynamodb:UpdateItem"
        ]

        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "dynamodb_attach" {

  role       = aws_iam_role.lambda_role.name
  policy_arn = aws_iam_policy.dynamodb_policy.arn

}

resource "aws_lambda_function" "create_user" {

  function_name = "create-user"

  handler = "create_user.lambda_handler"
  runtime = "python3.11"

  role = aws_iam_role.lambda_role.arn

  filename = "../../python-handler/create_user.zip"

  environment {
    variables = {
      TABLE_NAME = var.table_name
    }
  }

}

resource "aws_lambda_function" "get_user" {

  function_name = "get-user"

  handler = "get_user.lambda_handler"
  runtime = "python3.11"

  role = aws_iam_role.lambda_role.arn

  filename = "../../python-handler/get_user.zip"

  environment {
    variables = {
      TABLE_NAME = var.table_name
    }
  }

}

resource "aws_lambda_function" "update_user" {

  function_name = "update-user"

  handler = "update_user.lambda_handler"
  runtime = "python3.11"

  role = aws_iam_role.lambda_role.arn

  filename = "../../python-handler/update_user.zip"

  environment {
    variables = {
      TABLE_NAME = var.table_name
    }
  }

}

resource "aws_lambda_function" "delete_user" {

  function_name = "delete-user"

  handler = "delete_user.lambda_handler"
  runtime = "python3.11"

  role = aws_iam_role.lambda_role.arn

  filename = "../../python-handler/delete_user.zip"

  environment {
    variables = {
      TABLE_NAME = var.table_name
    }
  }

}

