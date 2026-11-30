resource "aws_instance" "my_instance" {
  tags = {
    Name = "my-first-server"
  }

  ami                    = var.ami_id
  instance_type          = var.itype
  vpc_security_group_ids = [aws_security_group.mysg.id]
  subnet_id              = aws_subnet.my_subnet.id
  key_name               = "sateeshkey"
  root_block_device {
    volume_size = 30
  }

}