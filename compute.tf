data "aws_ami" "amazon_linux" {
  most_recent = true
  owners = ["amazon"]

  filter {
    name = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

resource "aws_instance" "frontend_a" {
  ami                    = data.aws_ami.amazon_linux.id  
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_subnet_A.id 
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name = "${var.project_name}-frontend-a"
  }
}

resource "aws_instance" "frontend_b" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_subnet_B.id 
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name = "${var.project_name}-frontend-b"
  }
}

resource "aws_instance" "backend_a" {
  ami                    = data.aws_ami.amazon_linux.id  
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_subnet_A.id 
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name = "${var.project_name}-backend-a"
  }
}

resource "aws_instance" "backend_b" {
  ami                    = data.aws_ami.amazon_linux.id
  instance_type          = "t2.micro"
  subnet_id              = aws_subnet.private_subnet_B.id 
  vpc_security_group_ids = [aws_security_group.app_sg.id]

  tags = {
    Name = "${var.project_name}-backend-b"
  }
}

# ALB target group list
resource "aws_lb_target_group_attachment" "frontend_a" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.frontend_a.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "frontend_b" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.frontend_b.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "backend_a" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.backend_a.id
  port             = 80
}

resource "aws_lb_target_group_attachment" "backend_b" {
  target_group_arn = aws_lb_target_group.app_tg.arn
  target_id        = aws_instance.backend_b.id
  port             = 80
}


