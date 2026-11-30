resource "aws_security_group" "mysg" {
  name        = "terra-sg"
  vpc_id      = aws_vpc.my_vpc.id
  description = "Created by Terraform"

  dynamic "ingress" {
    for_each = var.ports
    content {
      from_port   = ingress.value
      to_port     = ingress.value
      cidr_blocks = ["0.0.0.0/0"]
      protocol    = "tcp"
    }
  }

  egress {
    from_port   = "0"
    to_port     = "0"
    cidr_blocks = ["0.0.0.0/0"]
    protocol    = "-1"
  }
}

