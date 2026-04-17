provider "aws" {
	region = "us-east-1"
}

# VPC >>

resource "aws_vpc" "main_vpc" {
	cidr_block = "10.0.0.0/16"
	
	tags = {
		Name = "MyVPC"
	}
}

# Internet Gateway >>

resource "aws_internet_gateway" "main_igw" {
	vpc_id	= aws_vpc.main_vpc.id
}


# SUBNET (public) >>>

resource "aws_subnet" "public" {
	vpc_id	= aws_vpc.main_vpc.id
	cidr_block	= "10.0.1.0/24"
	map_public_ip_on_launch	= true

	tags = {
		Name = "Public_subnet"
	}
}


# Route Table >>>

resource "aws_route_table" "rt" {
	vpc_id	= aws_vpc.main_vpc.id

}

# Route to Internet >>>

resource "aws_route" "internet_access" {
	route_table_id	= aws_route_table.rt.id
	destination_cidr_block	= "0.0.0.0/0"
	gateway_id	=	aws_internet_gateway.main_igw.id
	}

# Associate subnet with route table

resource "aws_route_table_association" "association" {
	subnet_id	= aws_subnet.public.id
	route_table_id	= aws_route_table.rt.id
	}


# Security Group

resource "aws_security_group" "main_sg" {
	vpc_id	=	aws_vpc.main_vpc.id

	ingress {
		from_port = 22
		to_port   = 22
		protocol  = "tcp"
		cidr_blocks = ["0.0.0.0/0"]
	}
}


# EC2 Instance >>>

resource "aws_instance" "instance1" {
	ami		=	"ami-098e39bafa7e7303d"	
	instance_type	=	"t3.micro"
	key_name 	= 	"terraform-key"

	subnet_id 	=	aws_subnet.public.id
	vpc_security_group_ids = [aws_security_group.main_sg.id]
	
	tags = {
		Name = "VPC-Server"
	}
}
	
	





