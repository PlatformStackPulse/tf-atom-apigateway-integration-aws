# Unit Tests for tf-atom-apigateway-integration-aws
#
# These tests use a mock provider — no real AWS calls are made.
# Run with:         terraform test -test-directory=tests/unit
# Run verbose:      terraform test -test-directory=tests/unit -verbose
# Run one test:     terraform test -test-directory=tests/unit -run "creates_when_enabled"
#
# Assertions target plan-KNOWN values only (tf-label id, input pass-throughs,
# resource count, enabled output). Computed attributes such as the integration
# id/arn are unknown under a mock provider and are therefore NOT asserted on.

mock_provider "aws" {}

variables {
  # null-label identity
  namespace = "eg"
  stage     = "test"
  name      = "thing"

  # module-required inputs
  rest_api_id = "abc123def4"
  resource_id = "res567xyz8"
  http_method = "POST"

  # optional inputs with valid sample values
  integration_type        = "AWS_PROXY"
  integration_http_method = "POST"
  uri                     = "arn:aws:apigateway:us-east-1:lambda:path/2015-03-31/functions/arn:aws:lambda:us-east-1:123456789012:function:eg-test-thing/invocations"
}

# ---------------------------------------------------------------------------
# Test: module creates the integration when enabled (default)
# ---------------------------------------------------------------------------
run "creates_when_enabled" {
  command = plan

  assert {
    condition     = module.this.id == "eg-test-thing"
    error_message = "null-label id should be 'eg-test-thing'"
  }

  assert {
    condition     = length(aws_api_gateway_integration.this) == 1
    error_message = "exactly one aws_api_gateway_integration should be planned when enabled"
  }

  assert {
    condition     = output.enabled == true
    error_message = "enabled output should be true by default"
  }

  assert {
    condition     = aws_api_gateway_integration.this[0].type == "AWS_PROXY"
    error_message = "integration type should pass through as AWS_PROXY"
  }
}

# ---------------------------------------------------------------------------
# Test: module creates nothing when disabled
# ---------------------------------------------------------------------------
run "disabled_creates_nothing" {
  command = plan

  variables {
    enabled = false
  }

  assert {
    condition     = length(aws_api_gateway_integration.this) == 0
    error_message = "no aws_api_gateway_integration should be planned when enabled = false"
  }

  assert {
    condition     = output.integration_id == null
    error_message = "integration_id output should be null when disabled"
  }

  assert {
    condition     = output.enabled == false
    error_message = "enabled output should be false when disabled"
  }
}
