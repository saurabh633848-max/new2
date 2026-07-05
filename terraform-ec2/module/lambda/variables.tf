variable "function_name" {
  description = "Lambda Function Name"
  type        = string
}

variable "runtime" {
  description = "Lambda Runtime"
  type        = string
}

variable "handler" {
  description = "Lambda Handler"
  type        = string
}

variable "filename" {
  description = "Lambda Deployment Package"
  type        = string
}

variable "timeout" {
  description = "Lambda Timeout"
  type        = number
  default     = 600
}

variable "environment_variables" {
  description = "Lambda Environment Variables"
  type        = map(string)
  default     = {}
}