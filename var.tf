variable aws_region {
 default = "us-east-1"
}
variable "vpc_cidr" {
 default = "10.0.0.0/16"
}

variable "subneta_cidr" {
 default = "10.0.1.0/24"
}

variable "az_a" {
 default = "us-east-1a"
}

variable "subnetb_cidr" {
 default = "10.0.2.0/24"
}

variable "az_b" {
 default = "us-east-1b"
}

variable "ami_id" {
 default = "ami-0c02fb55956c7d316"
}

variable "instance_type" {
 default = "t2.micro"
}

variable "key_name" {
 default = "mykey2"
}
