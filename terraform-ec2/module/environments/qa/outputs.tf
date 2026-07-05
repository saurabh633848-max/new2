# output "instance_id" {
#   description = "EC2 Instance ID"
#   value       = module.ec2.instance_id
# }

# output "security_group_id" {
#   description = "Security Group ID"
#   value       = module.security_group.sg_id
# }

output "lambda_function_name" {
  description = "Lambda Function Name"
  value       = module.lambda.lambda_function_name
}

output "lambda_arn" {
  description = "Lambda ARN"
  value       = module.lambda.lambda_arn
}

output "lambda2_function_name" {
  value = module.lambda2.lambda_function_name
}

output "lambda2_arn" {
  value = module.lambda2.lambda_arn
}