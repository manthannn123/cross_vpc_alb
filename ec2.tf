resource "aws_instance" "server1" {
  subnet_id                   = aws_subnet.vpc1_subnet1.id
  instance_type               = "t3.micro"
  ami                         = "ami-0ff5003538b60d5ec"
  key_name                    = "linux-all-key-pair"
  vpc_security_group_ids      = [aws_security_group.vpc1_sg.id]
  associate_public_ip_address = true
  tags = {
    Name = "server1"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
sudo echo "<html><head><title>Karwar</title></head><body bgcolor="silver"><h1>welcome to the land of coast </h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}

resource "aws_instance" "server2" {
  subnet_id                   = aws_subnet.vpc1_subnet2.id
  instance_type               = "t3.micro"
  ami                         = "ami-0ff5003538b60d5ec"
  key_name                    = "linux-all-key-pair"
  vpc_security_group_ids      = [aws_security_group.vpc1_sg.id]
  associate_public_ip_address = true
  tags = {
    Name = "server2"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
sudo echo "<html><head><title>Karwar</title></head><body bgcolor="gold"><h1>welcome to the land of coast </h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}

resource "aws_instance" "server3" {
  subnet_id                   = aws_subnet.vpc1_subnet3.id
  instance_type               = "t3.micro"
  ami                         = "ami-0ff5003538b60d5ec"
  key_name                    = "linux-all-key-pair"
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.vpc1_sg.id]
  tags = {
    Name = "server3"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
sudo echo "<html><head><title>Karwar</title></head><body bgcolor="lime"><h1>welcome to the land of coast </h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}

resource "aws_instance" "server4" {
  subnet_id                   = aws_subnet.vpc2_subnet1.id
  ami                         = "ami-0ff5003538b60d5ec"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.vpc2_sg.id]
  tags = {
    Name = "server2"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
sudo echo "<html><head><title>Karwar</title></head><body bgcolor="skyblue"><h1>welcome to the land of coast </h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}

resource "aws_instance" "server5" {
  subnet_id                   = aws_subnet.vpc2_subnet2.id
  ami                         = "ami-0ff5003538b60d5ec"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.vpc2_sg.id]
  tags = {
    Name = "server5"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
sudo echo "<html><head><title>Karwar</title></head><body bgcolor="blue"><h1>welcome to the land of coast </h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}

resource "aws_instance" "server6" {
  subnet_id                   = aws_subnet.vpc2_subnet3.id
  ami                         = "ami-0ff5003538b60d5ec"
  instance_type               = "t3.micro"
  key_name                    = "linux-all-key-pair"
  associate_public_ip_address = true
  vpc_security_group_ids      = [aws_security_group.vpc2_sg.id]
  tags = {
    Name = "server6"
  }
  user_data = <<EOF
#!/bin/bash
sudo yum update -y
sudo yum install httpd -y
sudo systemctl start httpd
sudo systemctl enable httpd
sudo echo "<html><head><title>Karwar</title></head><body bgcolor="green"><h1>welcome to the land of coast </h1></body></html>" > /var/www/html/index.html
sudo systemctl restart httpd
EOF
}
