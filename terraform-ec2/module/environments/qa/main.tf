# module "security_group" {
#   source = "../../securitygroup"

#   name   = "apim-qa-testgroup"
#   vpc_id = var.vpc_id
# }

# module "ec2" {
#   source = "../../ec2"

#   ami_id            = var.ami_id
#   instance_type     = "t3.micro"
#   subnet_id         = var.subnet_id
#   security_group_id = module.security_group.sg_id
#   name              = "apim-qa-testec2"
# }

module "lambda" {
  source = "../../lambda"

  function_name = "test-python-qa"

  runtime = "python3.12"
  handler = "test.lambda_handler"

  filename = "../../test.py.zip"

  timeout = 900

  environment_variables = {
    url = "suzuki.com"
    env = "qa"
  }
}

module "lambda2" {
  source = "../../lambda"

  function_name = "test-python-qa-2"

  runtime  = "python3.12"
  handler  = "test.lambda_handler"
  filename = "../../test.py.zip"

  timeout = 600

  environment_variables = {
    url = "suzuki.com"
    env = "qa"
  }
}