############################################
# DR Provider
############################################

provider "aws" {
  alias  = "dr"
  region = var.dr_region
}

############################################
# Cross Region S3 Replication Example
############################################

resource "aws_s3_bucket" "dr_bucket" {
  provider = aws.dr
  bucket   = "${var.environment}-dr-bucket"
}