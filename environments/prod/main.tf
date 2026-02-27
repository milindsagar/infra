############################################
# VPC
############################################

module "vpc" {
  source                 = "../../modules/vpc"
  environment            = var.environment
  vpc_cidr               = var.vpc_cidr
  kms_key_id             = var.kms_key_id
  flow_logs_iam_role_arn = var.flow_logs_iam_role_arn
}

############################################
# EKS (High Availability)
############################################

module "eks" {
  source              = "../../modules/eks"
  environment         = var.environment
  private_subnets     = module.vpc.private_app_subnets
  cluster_version     = var.cluster_version
  oidc_thumbprint     = var.oidc_thumbprint

  desired_size        = 3
  min_size            = 3
  max_size            = 6

  node_instance_types = ["m6i.large"]
  capacity_type       = "ON_DEMAND"
}

############################################
# Lambda (Prod hardened)
############################################

module "lambda" {
  source              = "../../modules/lambda"
  environment         = var.environment
  function_name       = "transaction-processor"
  runtime             = "nodejs18.x"
  handler             = "index.handler"
  filename            = "lambda.zip"
  private_subnets     = module.vpc.private_app_subnets
  security_group_ids  = []
  kms_key_id          = var.kms_key_id

  memory_size         = 1024
  timeout             = 60
}

############################################
# API Gateway (Custom Domain + mTLS)
############################################

module "api_gateway" {
  source               = "../../modules/api-gateway"
  environment          = var.environment
  api_name             = "banking-api"
  integration_uri      = module.lambda.lambda_function_arn
  lambda_function_name = module.lambda.lambda_function_name
  kms_key_id           = var.kms_key_id

  enable_custom_domain  = true
  domain_name           = "api.bank.com"
  acm_certificate_arn   = module.acm.cert_arn
  mtls_truststore_s3_uri = "s3://mtls-prod-bucket/truststore.pem"

  throttle_burst_limit = 500
  throttle_rate_limit  = 200
}

############################################
# Observability (Full)
############################################

module "observability" {
  source      = "../../modules/cloudwatch-xray"
  environment = var.environment
  region      = var.region
  kms_key_id  = var.kms_key_id
}