resource "aws_instance" "test-server" {
  ami             = "ami-0aacbf72109c53c0c"
  instance_type   = "t3.micro"
  key_name        = "tvs-private-key"
  security_groups = ["tvs-linux-sg"]
  tags = {
    Name = "webserevr"
    Env  = "testing"
  }
}

resource "aws_ebs_volume" "att-ebs" {
  availability_zone = aws_instance.test-server.availability_zone
  size              = 2
  type              = "gp3"
  tags = {
    name = "additional-EBS"
  }
}

resource "aws_volume_attachment" "attach-ebs" {
  device_name = "/dev/sdc"
  volume_id   = aws_ebs_volume.att-ebs.id
  instance_id = aws_instance.test-server.id
}
