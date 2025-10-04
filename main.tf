resource "aws_vpc" "main" {
 cidr_block = var.vpc_cidr
}
resource "aws_subnet" "subneta" {
 vpc_id = aws_vpc.main.id
 cidr_block = var.subneta_cidr
 availability_zone = var.az_a
}
resource "aws_subnet" "subnetb" {
 vpc_id = aws_vpc.main.id
 cidr_block = var.subnetb_cidr
 availability_zone = var.az_b
}
resource "aws_internet_gateway" "igw" {
 vpc_id = aws_vpc.main.id
}
resource "aws_route_table" "rt-01" {
 vpc_id = aws_vpc.main.id
}
resource "aws_route_table_association" "rt-02" {
 subnet_id = aws_subnet.subneta.id
 route_table_id = aws_route_table.rt-01.id
}
resource "aws_route_table_association" "rt-03" {
 subnet_id = aws_subnet.subnetb.id
 route_table_id = aws_route_table.rt-01.id
}
resource "aws_security_group" "sg_01"{
 name = "ec2_sg_allow_ssh_http"
 vpc_id = aws_vpc.main.id

 ingress {
  description = "allow SSH"
  from_port = 22
  to_port = 22
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
 ingress {
  description = "allow http"
  from_port = 80
  to_port = 80
  protocol = "tcp"
  cidr_blocks = ["0.0.0.0/0"]
}
}

resource "aws_instance" "example"{
 ami = var.ami_id
 instance_type = var.instance_type
 key_name = var.key_name
 subnet_id = aws_subnet.subneta.id
 vpc_security_group_ids = [aws_security_group.sg_01.id]
}
#Creating target group

resource "aws_lb_target_group" "tg-01" {
 name = "app-tg"
 port = 80
 protocol = "HTTP"
 vpc_id = aws_vpc.main.id
 health_check {
  path = "/"
  interval = 30
  timeout = 5
  healthy_threshold = 2
  unhealthy_threshold = 2
  matcher = "200"
}
}
#Target group attachment to Ec2

resource "aws_lb_target_group_attachment" "ec2_attachment" {
 target_group_arn = aws_lb_target_group.tg-01.arn
 target_id = aws_instance.example.id
 port =80
}

# Creating load balancer

resource "aws_lb" "app_lb" {
 name = "app-load-balancer"
 internal = false
 load_balancer_type = "application"
 security_groups = [aws_security_group.sg_01.id]
 subnets = [aws_subnet.subneta.id,aws_subnet.subnetb.id]
}

#creating listener

resource "aws_lb_listener" "app_listener" {
 load_balancer_arn = aws_lb.app_lb.arn
 port = 80
 protocol = "HTTP"
 default_action {
  type = "forward"
  target_group_arn = aws_lb_target_group.tg-01.arn
}
}
