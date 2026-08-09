
data "aws_ami" "ubuntu" {
  most_recent = true

  owners = ["099720109477"]

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

resource "aws_instance" "jenkins" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [
    var.jenkins_sg_id
  ]

  tags = {
    Name = "Jenkins-Server"
  }
}

resource "aws_instance" "k3s" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [
    var.k3s_sg_id
  ]

  tags = {
    Name = "K3s-Server"
  }
}

resource "aws_db_instance" "postgres" {
  identifier = "pern-postgres-db"

  engine         = "postgres"
  engine_version = "18.4"

  instance_class = "db.t3.micro"

  allocated_storage = 20

  db_name  = "perntodo"
  username = var.db_username
  password = var.db_password

  publicly_accessible = false

  skip_final_snapshot = true
  deletion_protection = false

  vpc_security_group_ids = [var.rds_sg_id]

  tags = {
    Name = "Postgres-RDS"
  }
}
