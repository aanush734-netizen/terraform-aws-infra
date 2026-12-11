resource "aws_instance" "server" {
  ami                         = "ami-006f82a1d5a27da54"
  instance_type               = "t3.micro"
  key_name                    = "key-pem"

  # Connect EC2 to public subnet
  subnet_id = aws_subnet.public_subnet.id

  # Attach security group
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  # Assign public IP
  associate_public_ip_address = true

  tags = {
    Name = "server"
  }
}
