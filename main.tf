# example root configuration; environment-specific stacks should live under environments/*

module "vpc" {
  source                 = "./modules/vpc"
  environment            = var.environment
  vpc_cidr               = var.vpc_cidr
  kms_key_id             = var.kms_key_id
  flow_logs_iam_role_arn = var.flow_logs_iam_role_arn
}

module "eks" {
  source          = "./modules/eks"
  environment     = var.environment
  private_subnets = module.vpc.private_app_subnets
  cluster_version = var.cluster_version
  oidc_thumbprint = var.oidc_thumbprint
}

module "lambda" {
  source            = "./modules/lambda"
  environment       = var.environment
  function_name     = var.lambda_function_name
  runtime           = var.lambda_runtime
  handler           = var.lambda_handler
  filename          = var.lambda_filename
  private_subnets   = module.vpc.private_app_subnets
  security_group_ids = []
  kms_key_id        = var.kms_key_id
}

module "api_gateway" {
  source                = "./modules/api-gateway"
  environment           = var.environment
  api_name              = var.api_name
  integration_uri       = module.lambda.lambda_function_arn
  lambda_function_name  = module.lambda.lambda_function_name
  kms_key_id            = var.kms_key_id
}

module "sqs_sns" {
  source      = "./modules/sqs-sns"
  environment = var.environment
  queue_name  = var.sqs_queue_name
  topic_name  = var.sqs_topic_name
  kms_key_id  = var.kms_key_id
}

module "cloudwatch_xray" {
  source      = "./modules/cloudwatch-xray"
  environment = var.environment
  region      = var.region
  kms_key_id  = var.kms_key_id
}

# remaining modules removed or left for future implementation