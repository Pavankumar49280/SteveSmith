resource "aws_instance" "my_instance" {
    tags = {
        Name = "Pavan-Server"
    }

    instance_type =  var.itype
    ami = var.ami_id
    key_name = "sateeshkey"
}