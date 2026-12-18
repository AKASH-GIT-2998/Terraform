resource "aws_instance" "web" {
  ami                         = "ami-043185b29ae38a3fc"
  associate_public_ip_address = true
  instance_type               = "t2.micro"
  subnet_id                   = aws_subnet.public-subnet.id
  vpc_security_group_ids      = [aws_security_group.public_http_traffic.id]
  root_block_device {
    delete_on_termination = true
    volume_size           = 10
    volume_type           = "gp3"
  }
  lifecycle {
    create_before_destroy = true
    ignore_changes = [ tags ]
  }
  tags = merge(local.common_tags, {
    Name = "Project-1-EC2"
  })
  user_data = <<-EOF
  #!/bin/bash
  apt-get update -y
  apt-get install -y nginx
  systemctl enable nginx
  systemctl start nginx
  EOF
}