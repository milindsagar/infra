module "vpc" {
  source                 = "../../modules/vpc"
  environment            = var.environment
  vpc_cidr               = var.vpc_cidr
  kms_key_id             = var.kms_key_id
  flow_logs_iam_role_arn = var.flow_logs_iam_role_arn
}

module "eks" {
  source              = "../../modules/eks"
  environment         = var.environment
  private_subnets     = module.vpc.private_app_subnets
  cluster_version     = var.cluster_version
  oidc_thumbprint     = var.oidc_thumbprint
  desired_size        = 2
  min_size            = 2
  max_size            = 3
}

module "lambda" {
  source              = "../../modules/lambda"
  environment         = var.environment
  function_name       = "banking-uat-function"
  runtime             = "nodejs18.x"
  handler             = "index.handler"
  filename            = "lambda.zip"
  private_subnets     = module.vpc.private_app_subnets
  security_group_ids  = []
  kms_key_id          = var.kms_key_id
}

module "api_gateway" {
  source               = "../../modules/api-gateway"
  environment          = var.environment
  api_name             = "banking-api"
  integration_uri      = module.lambda.lambda_function_arn
  lambda_function_name = module.lambda.lambda_function_name
  kms_key_id           = var.kms_key_id

  enable_custom_domain = false   # UAT मध्ये optional
}

module "observability" {
  source      = "../../modules/cloudwatch-xray"
  environment = var.environment
  region      = var.region
  kms_key_id  = var.kms_key_id
}