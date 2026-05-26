variable "rest_api_id" {
  description = "ID of the REST API"
  type        = string
  validation {
    condition     = length(var.rest_api_id) > 0
    error_message = "rest_api_id must not be empty."
  }
}

variable "resource_id" {
  description = "ID of the API Gateway resource"
  type        = string
  validation {
    condition     = length(var.resource_id) > 0
    error_message = "resource_id must not be empty."
  }
}

variable "http_method" {
  description = "HTTP method (GET, POST, etc.)"
  type        = string
}

variable "integration_type" {
  description = "Integration type (AWS, AWS_PROXY, HTTP, HTTP_PROXY, MOCK)"
  type        = string
  default     = "AWS_PROXY"
  validation {
    condition     = contains(["AWS", "AWS_PROXY", "HTTP", "HTTP_PROXY", "MOCK"], var.integration_type)
    error_message = "integration_type must be AWS, AWS_PROXY, HTTP, HTTP_PROXY, or MOCK."
  }
}

variable "integration_http_method" {
  description = "Integration HTTP method (usually POST for Lambda)"
  type        = string
  default     = "POST"
}

variable "uri" {
  description = "Integration URI (Lambda invoke ARN, HTTP URL, etc.)"
  type        = string
  default     = null
}

variable "credentials" {
  description = "IAM role ARN for the integration"
  type        = string
  default     = null
}
