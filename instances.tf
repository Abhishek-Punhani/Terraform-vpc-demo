# Data source for latest Ubuntu AMI
data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # Canonical's AWS account ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Public EC2 Instance (Nginx Server)
resource "aws_instance" "tf_demo_public_ec2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.tf_demo_public_subnet.id
  availability_zone      = "ap-south-1a"
  key_name               = "main-key"
  vpc_security_group_ids = [aws_security_group.tf_demo_sg.id]

  user_data = <<-EOF
              #!/bin/bash
              apt-get update
              apt-get install -y nginx
              systemctl start nginx
              systemctl enable nginx
              EOF

  tags = {
    Name = "tf_demo_public_ec2"
  }
}

# Private EC2 Instance
resource "aws_instance" "tf_demo_private_ec2" {
  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.tf_demo_private_subnet.id
  availability_zone      = "ap-south-1a"
  key_name               = "main-key"
  vpc_security_group_ids = [aws_security_group.tf_demo_sg.id]

  tags = {
    Name = "tf_demo_private_ec2"
  }
}

# Elastic IP for Public Instance
resource "aws_eip" "tf_demo_eip" {
  instance = aws_instance.tf_demo_public_ec2.id
  tags = {
    Name = "tf_demo_eip"
  }
}
