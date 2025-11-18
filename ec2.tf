provider "aws"  {
  region = "ap-south-1"

  
}


resource "aws_instance" "deployer" {
  ami = "ami-03695d52f0d883f65"
  instance_type = "t2.micro"
  # use existing security group(created via aws console)
  vpc_security_group_ids = [aws_security_group.my-secure.id]
  key_name = aws_key_pair.deployer.key_name
  tags = {
    Name = "deployer"
  }

}

resource "aws_key_pair" "deployer" {
key_name = "deployer-key"
public_key = file ("~/.ssh/id_rsa.pub")
}


resource "aws_security_group" "my-secure" {
  name = "tf-secure"
  ingress {
    description = "allow ssh"
    to_port = 22
    from_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "allow http"
    to_port = 80
    from_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    description = "allow https"
    to_port = 443
    from_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    description = "allow all traffic"
    to_port = 0
    from_port = 0
    protocol = -1
    cidr_blocks = ["0.0.0.0/0"]
  }
 lifecycle {
   create_before_destroy = true
 }
}