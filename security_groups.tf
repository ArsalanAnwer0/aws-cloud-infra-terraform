// we are creating a security group

resource "aws_security_group" "alb_sg" {
  name        = "alb-sg"
  description = "Allow inbound HTTP and all outbound traffic"
  vpc_id      = aws_vpc.my_vpc.id

  // HTTP
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Be cautious: allows access from anywhere
  }
  // HTTPS
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"] # Be cautious: allows access from anywhere
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means "all protocols"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "alb-sg"
  }
}
resource "aws_security_group" "app_sg" {
  name        = "app-sg"
  description = "Allow inbound HTTP and alb-sg outbound traffic"
  vpc_id      = aws_vpc.my_vpc.id

  // HTTP
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
  }
  // HTTPS
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    security_groups = [aws_security_group.alb_sg.id]
   }
    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means "all protocols"
    cidr_blocks = ["0.0.0.0/0"]
  } 

  tags = {
    Name = "app-sg"
  } 
}
resource "aws_security_group" "db_sg" {
   name        = "db-sg"
  description = "Allow inbound HTTP and alb-sg outbound traffic"
  vpc_id      = aws_vpc.my_vpc.id

  // Inbound traffic only from app
  ingress {
    from_port   = 5432
    to_port     = 5432
    protocol    = "tcp"
    security_groups = [aws_security_group.app_sg.id]
  }
    egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" # -1 means "all protocols"
    cidr_blocks = ["0.0.0.0/0"]
  } 

  tags = {
    Name = "db-sg"
  }  
}

