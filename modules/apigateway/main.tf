resource "aws_apigatewayv2_api" "api" {

  name          = "user-api"
  protocol_type = "HTTP"

}

resource "aws_apigatewayv2_integration" "create" {

  api_id = aws_apigatewayv2_api.api.id

  integration_type       = "AWS_PROXY"
  integration_uri        = var.create_lambda.invoke_arn
  integration_method     = "POST"
  payload_format_version = "2.0"

}

resource "aws_apigatewayv2_route" "create_user" {

  api_id = aws_apigatewayv2_api.api.id
  route_key = "POST /users"
  target = "integrations/${aws_apigatewayv2_integration.create.id}"

}

resource "aws_apigatewayv2_route" "get_user" {

  api_id = aws_apigatewayv2_api.api.id
  route_key = "GET /users/{id}"
  target = "integrations/${aws_apigatewayv2_integration.create.id}"

}

resource "aws_apigatewayv2_route" "update_user" {

  api_id = aws_apigatewayv2_api.api.id
  route_key = "PUT /users/{id}"
  target = "integrations/${aws_apigatewayv2_integration.create.id}"

}

resource "aws_apigatewayv2_route" "delete_user" {

  api_id = aws_apigatewayv2_api.api.id
  route_key = "DELETE /users/{id}"
  target = "integrations/${aws_apigatewayv2_integration.create.id}"

}

resource "aws_apigatewayv2_stage" "default" {

  api_id = aws_apigatewayv2_api.api.id
  name        = "$default"
  auto_deploy = true

}