resource "aws_security_group" "Tacotuesday_SG" {
  name        = "tacotuesday_SG"
  description = "Allow  inbound traffic and all outbound traffic to TacoTuesday instances"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "Tacotuesday_SG"
  }
}



resource "aws_vpc_security_group_ingress_rule" "Tacotuesday_SG_SSH" {
  security_group_id = aws_security_group.Tacotuesday_SG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22

  tags = {
    Name = "SSH"
  }
}

resource "aws_vpc_security_group_ingress_rule" "Tacotuesday_SG_HTTP" {
  security_group_id = aws_security_group.Tacotuesday_SG.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80

  tags = {
    Name = "HTTP"
  }
}



resource "aws_vpc_security_group_egress_rule" "egress" {
  security_group_id = aws_security_group.Tacotuesday_SG.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

############################ SG for ping
resource "aws_security_group" "Tacotuesday_SG_ping" {
  name        = "Tacotuesday_SG_ping"
  description = "Allow icmp for ping"
  vpc_id      = aws_vpc.main.id

  tags = {
    Name = "Tacotuesday_SG_ping"
  }
}

resource "aws_vpc_security_group_ingress_rule" "icmp" {
  security_group_id = aws_security_group.Tacotuesday_SG_ping.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = -1
  ip_protocol = "icmp"
  to_port     = -1
}

resource "aws_vpc_security_group_egress_rule" "egress_for_ping" {
  security_group_id = aws_security_group.Tacotuesday_SG_ping.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}



# resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
#   security_group_id = aws_security_group.allow_tls.id
#   cidr_ipv4         = aws_vpc.main.cidr_block
#   from_port         = 443
#   ip_protocol       = "tcp"
#   to_port           = 443
# }

# resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv6" {
#   security_group_id = aws_security_group.allow_tls.id
#   cidr_ipv6         = aws_vpc.main.ipv6_cidr_block
#   from_port         = 443
#   ip_protocol       = "tcp"
#   to_port           = 443
# }

# resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
#   security_group_id = aws_security_group.allow_tls.id
#   cidr_ipv4         = "0.0.0.0/0"
#   ip_protocol       = "-1" # semantically equivalent to all ports
# }

# resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
#   security_group_id = aws_security_group.allow_tls.id
#   cidr_ipv6         = "::/0"
#   ip_protocol       = "-1" # semantically equivalent to all ports
# }
# Copy
# NOTE on Egress rules:
# By default, AWS creates an ALLOW ALL egress rule when creating a new Security Group inside of a VPC. When creating a new Security Group inside a VPC, Terraform will remove this default rule, and require you specifically re-create it if you desire that rule. We feel this leads to fewer surprises in terms of controlling your egress rules. If you desire this rule to be in place, you can use this egress block:

# resource "aws_security_group" "example" {
#   # ... other configuration ...

#   egress {
#     from_port        = 0
#     to_port          = 0
#     protocol         = "-1"
#     cidr_blocks      = ["0.0.0.0/0"]
#     ipv6_cidr_blocks = ["::/0"]
#   }
# }
