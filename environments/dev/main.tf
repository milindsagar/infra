module "vpc" {
  source                 = "../../modules/vpc"
  environment            = var.environment
  vpc_cidr               = var.vpc_cidr
  kms_key_id             = var.kms_key_id
  flow_logs_iam_role_arn = var.flow_logs_iam_role_arn
}

module "eks" {
  source          = "../../modules/eks"
  environment     = var.environment
  private_subnets = module.vpc.private_app_subnets
  cluster_version = var.cluster_version
  oidc_thumbprint = var.oidc_thumbprint
}

module "lambda" {
  source         = "../../modules/lambda"
  environment    = var.environment
  function_name  = "banking-dev-function"
  runtime        = "nodejs18.x"
  handler        = "index.handler"
  filename       = "lambda.zip"
  private_subnets = module.vpc.private_app_subnets
  security_group_ids = []
  kms_key_id     = var.kms_key_id
}

module "api_gateway" {
  source               = "../../modules/api-gateway"
  environment          = var.environment
  api_name             = "banking-api"
  integration_uri      = module.lambda.lambda_function_arn
  lambda_function_name = module.lambda.lambda_function_name
  kms_key_id           = var.kms_key_id
}