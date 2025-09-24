variable "region" {
  type    = string
  default = "us-east-1"
}

variable "ssh_cidr" {
  type    = string
  default = "0.0.0.0/0"
}

variable "instance_type" {
  type    = string
  default = "t2.micro"
}
