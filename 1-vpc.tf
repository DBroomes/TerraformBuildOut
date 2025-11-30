# VPC resoursce
# Create a VPC with a specified CIDR block
resource "aws_vpc" "main" {
  # region = ""


  cidr_block = "10.108.0.0/16"

  tags = {
    Name = "tacotuesday-vpc"

  }
}
