variable "ami_id" {
  type    = string
  default = "ami-07c7e8b60dec8165c"

}

variable "itype" {
  type    = string
  default = "t3.micro"
}

variable "ports" {
  type    = list(number)
  default = [22, 80, 8080]
}