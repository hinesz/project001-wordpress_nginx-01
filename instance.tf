//security group for the ec2 instance
resource "aws_security_group" "allow_internet_traffic" {
  name        = "allow_internet_traffic"
  description = "allow ec2 instnace to have traffic go in and out"
  vpc_id      = aws_vpc.project1_vpc.id

  tags = {
    Name = "allow_internet_traffic"
  }
}


resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.allow_internet_traffic.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}
resource "aws_vpc_security_group_ingress_rule" "allow_https" {
  security_group_id = aws_security_group.allow_internet_traffic.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

/*resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv6" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv6         = aws_vpc.main.ipv6_cidr_block
  from_port         = 443
  ip_protocol       = "tcp"
  to_port           = 443
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
} */



resource "aws_instance" "project1_instance" {
    ami = "ami-0014cff2b4e8954f3"
    instance_type = "t2.micro"
    vpc_security_group_ids = [aws_security_group.allow_internet_traffic.id]
    subnet_id = aws_subnet.public.id
    associate_public_ip_address = true

    tags = {
        name = "project1_instance"
    }

    
}