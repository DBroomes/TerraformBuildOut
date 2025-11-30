resource "aws_instance" "web_server" {
  ami                         = "ami-0fa3fe0fa7920f68e"
  associate_public_ip_address = true
  instance_type               = "t3.micro"
  # key_name =
  vpc_security_group_ids = [aws_security_group.Tacotuesday_SG_ping.id, aws_security_group.Tacotuesday_SG.id]
  subnet_id              = aws_subnet.public-us-east-1a.id

  user_data = file("user_data.sh")

  tags = {
    Name = "web-server"
  }
}
