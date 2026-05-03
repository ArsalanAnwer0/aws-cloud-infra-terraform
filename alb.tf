resource "aws_lb" "main" {
    name = "${var.project_name}-alb"
    internal = false
    load_balancer_type = "application"
    security_groups = [aws_security_group.alb_sg.id]
    subnets = [aws_subnet.public_subnet_A.id, aws_subnet.public_subnet_B.id]

    tags = {
        Name = "${var.project_name}-alb"
    }
}

resource "aws_lb_target_group" "app_tg" {
  name = "${var.project_name}-lb-target"
  port = 80 # port app listens to
  protocol = "HTTP"
  vpc_id = aws_vpc.my_vpc.id 

  health_check {
    path = "/" # LB checks this URL to see if server healthy
    healthy_threshold = 2 # 2 success checks = healthy
    unhealthy_threshold = 2 # 2 fail checks = not healthy
  }
  tags = {
    Name = "${var.project_name}-lb-target" 
  }
}

resource "aws_lb_listener" "http" {
  load_balancer_arn = aws_lb.main.arn
  port = 80
  protocol = "HTTP"

  default_action {
    type = "forward"
    target_group_arn = aws_lb_target_group.app_tg.arn
  }
}