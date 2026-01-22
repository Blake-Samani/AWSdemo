##########################
# IAM Role for Lambda
##########################
resource "aws_iam_role" "lambda_exec" {
  # Create an IAM role in AWS
  # Local Terraform name: lambda_exec (used to reference in other resources)
  name = "lambda_execution_role"

  # Policy that allows AWS Lambda service to assume this role
  # This is required so Lambda can execute with the permissions of this role
  assume_role_policy = jsonencode({
    Version = "2012-10-17"        # Standard policy version
    Statement = [                 # List of permissions/statements
      {
        Action = "sts:AssumeRole" # Allow this action
        Effect = "Allow"          # Permission is granted
        Principal = {
          Service = "lambda.amazonaws.com"  # AWS Lambda service can assume this role
        }
      }
    ]
  })
}

##########################
# Attach AWS Managed Policy for CloudWatch Logging
##########################
resource "aws_iam_role_policy_attachment" "lambda_basic_execution" {
  # Attach a pre-defined AWS policy for basic Lambda execution
  # This allows the Lambda to write logs to CloudWatch
  role       = aws_iam_role.lambda_exec.name   # Interpolation: references IAM role we just created
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"
}

##########################
# Lambda Function
##########################
resource "aws_lambda_function" "demo" {
  function_name = "iac-demo"                    # Name of the Lambda function in AWS
  role          = aws_iam_role.lambda_exec.arn  # Interpolation: use ARN of IAM role for execution
  handler       = "index.handler"               # Filename + exported function name
  runtime       = "nodejs18.x"                  # Node.js runtime
  filename      = "../lambda/lambda.zip"       # Path to the zipped Lambda code

  # Terraform detects changes to this file and redeploys Lambda when the code changes
  source_code_hash = filebase64sha256("../lambda/lambda.zip")

  # Optional: Environment variables for the Lambda function
  environment {
    variables = {
      ENV = "dev"   # Example variable indicating environment
    }
  }
}

##########################
# Output the Lambda ARN
##########################
output "lambda_arn" {
  value       = aws_lambda_function.demo.arn  # Interpolation: get ARN of Lambda
  description = "The ARN of the deployed Lambda function" # For readability in Terraform output
}
