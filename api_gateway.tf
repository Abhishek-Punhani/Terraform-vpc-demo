# API Gateway
resource "aws_api_gateway_rest_api" "tf_demo_api" {
  name        = "tf_demo_api"
  description = "Demo API Gateway"
  endpoint_configuration {
    types = ["REGIONAL"]
  }
}

resource "aws_api_gateway_resource" "tf_demo_resource" {
  rest_api_id = aws_api_gateway_rest_api.tf_demo_api.id
  parent_id   = aws_api_gateway_rest_api.tf_demo_api.root_resource_id
  path_part   = "demo"
}

resource "aws_api_gateway_method" "tf_demo_method" {
  rest_api_id   = aws_api_gateway_rest_api.tf_demo_api.id
  resource_id   = aws_api_gateway_resource.tf_demo_resource.id
  http_method   = "GET"
  authorization = "NONE"
}

resource "aws_api_gateway_integration" "tf_demo_integration" {
  rest_api_id = aws_api_gateway_rest_api.tf_demo_api.id
  resource_id = aws_api_gateway_resource.tf_demo_resource.id
  http_method = aws_api_gateway_method.tf_demo_method.http_method
  type        = "MOCK"
}

resource "aws_api_gateway_deployment" "tf_demo_deployment" {
  depends_on  = [aws_api_gateway_integration.tf_demo_integration]
  rest_api_id = aws_api_gateway_rest_api.tf_demo_api.id
}

resource "aws_api_gateway_stage" "tf_demo_stage" {
  deployment_id = aws_api_gateway_deployment.tf_demo_deployment.id
  rest_api_id   = aws_api_gateway_rest_api.tf_demo_api.id
  stage_name    = "prod"
}

output "api_gateway_url" {
  value = aws_api_gateway_stage.tf_demo_stage.invoke_url
}
