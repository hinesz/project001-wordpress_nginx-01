locals {
    common_tags ={
        name = "public"
        managedby = "terraform"
        project = "01-resources"
    }
}

//vpc creation
resource "aws_vpc" "project1_vpc" {
    cidr_block = "10.0.0.0/16"
}

//vpc public subnet created
resource "aws_subnet" "public" {
    vpc_id = aws_vpc.project1_vpc.id
    map_public_ip_on_launch = true
    cidr_block = "10.0.0.0/24"

    tags =local.common_tags
}

resource "aws_internet_gateway" "project1_igw" {
    vpc_id = aws_vpc.project1_vpc.id
    tags = {
        name = "main"
    }
}

//attach IGW to vpc
resource "aws_internet_gateway_attachment" "project1_igw_attachment" {
    internet_gateway_id = aws_internet_gateway.project1_igw.id
    vpc_id = aws_vpc.project1_vpc.id
}

//create public routing table allowing any traffic not local to go out the IGW
resource "aws_route_table" "public_route" {
    vpc_id = aws_vpc.project1_vpc.id

    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.project1_igw.id
    }
    route {
        cidr_block = aws_vpc.project1_vpc.cidr_block
        gateway_id = "local"
    }
}

//associates the route table with subnet "public"
resource "aws_route_table_association" "associate_public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public_route.id
}
