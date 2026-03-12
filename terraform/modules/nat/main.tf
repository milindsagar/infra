############################################
# Elastic IP
############################################

resource "aws_eip" "nat" {
  domain = "vpc"

  tags = {
    Environment = var.environment
  }
}

############################################
# NAT Gateway
############################################

resource "aws_nat_gateway" "this" {
  allocation_id = aws_eip.nat.id
  subnet_id     = var.public_subnet_id

  tags = {
    Name        = "${var.environment}-nat"
    Environment = var.environment
  }
}