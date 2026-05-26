resource "aws_api_gateway_integration" "this" {
  count = module.this.enabled ? 1 : 0

  rest_api_id             = var.rest_api_id
  resource_id             = var.resource_id
  http_method             = var.http_method
  type                    = var.integration_type
  integration_http_method = var.integration_http_method
  uri                     = var.uri
  credentials             = var.credentials
}
