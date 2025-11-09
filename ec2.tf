resource "aws_instance" "ec2" {
  count         = 3
  ami           = "ami-0157af9aea2eef346"
  instance_type = "t2.micro"
  user_data     = file("apache.sh")


  tags = {
    Name        = "my-ec2-instance-${count.index + 1}" #count.index=0,1,2
    Environment = "dev"
    Component   = "ec2"
    ec2         = true

  }

}
