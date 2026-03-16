variable "http_api_name" { type = string}

variable "stage_name" { type = string}

variable "region" { type = string}

variable "lambda_function_name_get" { type = string}

variable "lambda_function_name_post" { type = string}

variable "lambda_function_name_put" { type = string}

variable "lambda_function_name_delete" { type = string}

variable "lambda_invoke_arn_get" { type = string}

variable "lambda_invoke_arn_post" { type = string}

variable "lambda_invoke_arn_put" { type = string}

variable "lambda_invoke_arn_delete" {type = string}

variable "cognito_user_pool_id" { type = string}

variable "cognito_client_id" { type = string}