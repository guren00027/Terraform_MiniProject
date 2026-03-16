#CloudWatch Log Group
resource "aws_cloudwatch_log_group" "api_logs" {
  name = "/aws/apigateway/user-http-api"
  retention_in_days = 14
}

# IAM Role for API Gateway Logging
resource "aws_iam_role" "apigateway_cloudwatch_role" {
  name = "apigateway-cloudwatch-role"

  assume_role_policy = jsondecode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          Service = "apigateway.amazon.com"
        }
        Action = "sts.AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy" "apigateway_logging_policy" {
  name = "apigateway-logging-policy"
  role   = aws_iam_role.apigateway_cloudwatch_role.id

  policy = jsondecode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]
        Resource = "*"
      }
    ]
  })
}

#HTTP API Creation
resource "aws_apigatewayv2_api" "http_api" {
  name = var.http_api_name
  protocol_type = "HTTP"
}

# JWT authorizer for cognito
resource "aws_apigatewayv2_authorizer" "jwt_authorizer" {
  api_id          = aws_apigatewayv2_api.http_api.id
  authorizer_type = "JWT"
  name            = "CognitoJWTAUthorizer"
  identity_sources = ["$request.header.Authorization"]

  jwt_configuration {
    # API Gateway will validate "aud" or "client_id" against this audience
    audience = [var.cognito_client_id]
    # Exact issuer format for Cognito:
    issuer = "https://cognito-idp.${var.region}.amazon.com/${var.cognito_user_pool_id}"
  }
}

# Stage with CloudWatch Logging
resource "aws_apigatewayv2_stage" "default" {
  api_id          = aws_apigatewayv2_api.http_api.id
  name            = var.stage_name
  auto_deploy     = true

  access_log_settings {
    destination_arn = aws_cloudwatch_log_group.api_logs.arn

    format          = jsondecode({
      requestId     = "$context.requestId"
      ip            = "$context.identity.sourceIp"
      requestTime   = "$context.requestTime"
      httpMethod    = "$context.requestMethod"
      status        = "$context.status"
    })
  }
}

# Lambda Integration
resource "aws_apigatewayv2_integration" "lambda_integration_get" {
  api_id           = aws_apigatewayv2_api.http_api.id
  integration_type = "AWS_PROXY"
  integration_uri = var.lambda_invoke_arn_get
  integration_method = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "lambda_integration_post" {
  api_id           = aws_apigatewayv2_api.http_api.id
  integration_type = "AWS_PROXY"
  integration_uri = var.lambda_invoke_arn_post
  integration_method = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "lambda_integration_put" {
  api_id           = aws_apigatewayv2_api.http_api.id
  integration_type = "AWS_PROXY"
  integration_uri = var.lambda_invoke_arn_put
  integration_method = "POST"
  payload_format_version = "2.0"
}

resource "aws_apigatewayv2_integration" "lambda_integration_delete" {
  api_id           = aws_apigatewayv2_api.http_api.id
  integration_type = "AWS_PROXY"
  integration_uri = var.lambda_invoke_arn_delete
  integration_method = "POST"
  payload_format_version = "2.0"
}

# Routes
resource "aws_apigatewayv2_route" "post_user" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "POST /users"
  target = "integrations/${aws_apigatewayv2_integration.lambda_integration_post.id}"

  authorization_type = "JWT"
  authorizer_id = aws_apigatewayv2_authorizer.jwt_authorizer.id
}

resource "aws_apigatewayv2_route" "get_users" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "GET /users"
  target = "integrations/${aws_apigatewayv2_integration.lambda_integration_get.id}"

  authorization_type = "JWT"
  authorizer_id = aws_apigatewayv2_authorizer.jwt_authorizer.id
}

resource "aws_apigatewayv2_route" "get_user" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "GET /user/{id}"
  target = "integrations/${aws_apigatewayv2_integration.lambda_integration_get.id}"

  authorization_type = "JWT"
  authorizer_id = aws_apigatewayv2_authorizer.jwt_authorizer.id
}

resource "aws_apigatewayv2_route" "put_user" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "PUT /user/{id}"
  target = "integrations/${aws_apigatewayv2_integration.lambda_integration_put.id}"

  authorization_type = "JWT"
  authorizer_id = aws_apigatewayv2_authorizer.jwt_authorizer.id
}

resource "aws_apigatewayv2_route" "delete_user" {
  api_id    = aws_apigatewayv2_api.http_api.id
  route_key = "DELETE /user/{id}"
  target = "integrations/${aws_apigatewayv2_integration.lambda_integration_delete.id}"

  authorization_type = "JWT"
  authorizer_id = aws_apigatewayv2_authorizer.jwt_authorizer.id
}

# Allow API Gateway to invoke lambda
resource "aws_lambda_permission" "apigw_permission_get" {
  statement_id = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name_get
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_permission_post" {
  statement_id = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name_post
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_permission_put" {
  statement_id = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name_put
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"
}

resource "aws_lambda_permission" "apigw_permission_delete" {
  statement_id = "AllowAPIGatewayInvoke"
  action        = "lambda:InvokeFunction"
  function_name = var.lambda_function_name_delete
  principal     = "apigateway.amazonaws.com"

  source_arn = "${aws_apigatewayv2_api.http_api.execution_arn}/*/*"
}