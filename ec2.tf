
resource "aws_instance" "my-nginx" {
  ami           = "ami-0c7d68785ec07306c" # Amazon Linux 2 AMI (HVM), SSD Volume Type in eu-north-1
  instance_type = "t3.micro"
  subnet_id     = aws_subnet.my_subnet_public.id
  vpc_security_group_ids = [aws_security_group.my-sg.id ]
  associate_public_ip_address = true    

  user_data = <<-EOF
              #!/bin/bash
              sudo yum update -y
              sudo yum install nginx -y
              sudo systemctl start nginx
              sudo systemctl enable nginx
              EOF

  tags = {
    Name = "my-nginx"
  }
  
}