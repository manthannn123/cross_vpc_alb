resource "aws_lb" "alb" {
  name               = "alb-cross-vpc"
  internal           = false
  load_balancer_type = "application"
  subnets = [
    aws_subnet.vpc1_subnet1.id,
    aws_subnet.vpc1_subnet2.id,
    aws_subnet.vpc1_subnet3.id
  ]
  security_groups = [aws_security_group.vpc1_sg.id]
  tags = {
    Name = "ALB"
  }
}

resource "aws_lb_target_group" "cross_vpc_tg" {
  port        = 80
  protocol    = "HTTP"
  target_type = "ip"
  vpc_id      = aws_vpc.lb_vpc1.id
}

resource "aws_lb_listener" "alb_listner" {
  load_balancer_arn = aws_lb.alb.arn
  port              = "80"
  protocol          = "HTTP"

  default_action {
    type             = "forward"
    target_group_arn = aws_lb_target_group.cross_vpc_tg.arn
  }
}

resource "aws_lb_target_group_attachment" "attach_server1" {
  target_group_arn = aws_lb_target_group.cross_vpc_tg.arn
  target_id        = aws_instance.server1.private_ip
  port             = 80
}

resource "aws_lb_target_group_attachment" "attach_server2" {
  target_group_arn = aws_lb_target_group.cross_vpc_tg.arn
  target_id        = aws_instance.server2.private_ip
  port             = 80
}
resource "aws_lb_target_group_attachment" "attach_server3" {
  target_group_arn = aws_lb_target_group.cross_vpc_tg.arn
  target_id        = aws_instance.server3.private_ip
  port             = 80
}

resource "aws_lb_target_group_attachment" "attach_server4" {
  target_group_arn  = aws_lb_target_group.cross_vpc_tg.arn
  target_id         = aws_instance.server4.private_ip
  port              = 80
  availability_zone = "all"
}

resource "aws_lb_target_group_attachment" "attach_server5" {
  target_group_arn  = aws_lb_target_group.cross_vpc_tg.arn
  target_id         = aws_instance.server5.private_ip
  port              = 80
  availability_zone = "all"
}

resource "aws_lb_target_group_attachment" "attach_server6" {
  target_group_arn  = aws_lb_target_group.cross_vpc_tg.arn
  target_id         = aws_instance.server6.private_ip
  port              = 80
  availability_zone = "all"
}
