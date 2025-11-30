resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name    = "tacotuesday-igw"
    Service = "application1"
    Owner   = "Luke"
    Planet  = "Musafar"
  }
}
