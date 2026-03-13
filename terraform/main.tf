# KEY PAIR SSH
resource "aws_key_pair" "at-key-pair-hamza" {
  key_name   = "tp-terraform-key"
  public_key = file("~/.ssh/tp-terraform-key.pub")
}

# SUBNETS PUBLICS 
resource "aws_subnet" "at-sn-public-hamza" {
  count = 2

  vpc_id                  = data.aws_vpc.existing.id
  cidr_block              = var.subnet_public_cidrs[count.index]
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "at-sn-public${count.index + 1}-hamza"
  }
}

# ROUTE TABLE PUBLIQUE (frontend)
resource "aws_route_table" "at-rt-public-hamza" {
  vpc_id = data.aws_vpc.existing.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = data.aws_internet_gateway.existing.id
  }

  tags = {
    Name = "at-rt-public1-hamza"
  }
}

# ASSOCIATIONS 
resource "aws_route_table_association" "public" {
  count = 2

  subnet_id      = aws_subnet.at-sn-public-hamza[count.index].id
  route_table_id = aws_route_table.at-rt-public-hamza.id
}

# SECURITY GROUP 
resource "aws_security_group" "at-sg-public-hamza" {
  name        = "at-sg-public-hamza"
  description = "Allow SSH and HTTP"
  vpc_id      = data.aws_vpc.existing.id

  ingress {
    description = "SSH"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    description = "HTTP"
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
  description = "Jenkins"
  from_port   = 8080
  to_port     = 8080
  protocol    = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "at-sg-public-hamza"
  }
}

# EC2 INSTANCES
resource "aws_instance" "at-instance-web-hamza" {
  count = 2

  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.at-sn-public-hamza[count.index].id
  vpc_security_group_ids = [aws_security_group.at-sg-public-hamza.id]
  key_name               = aws_key_pair.at-key-pair-hamza.key_name

  tags = {
    Name = "at-instance-web${count.index + 1}-hamza"
  }
}

