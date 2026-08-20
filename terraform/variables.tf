variable "aws_region" {
  default = "ap-south-2"
}

variable "key_name" {
  description = "AWS Key Pair"
  type        = string
}

variable "instance_type" {
  default = "t2.micro"
}

variable "jenkins_sg_id" {
  description = "Security Group ID for Jenkins"
  type        = string
}

variable "k3s_sg_id" {
  description = "Security Group ID for K3s"
  type        = string
}

variable "db_username" {
  type = string
}

variable "db_password" {
  type      = string
  sensitive = true
}

variable "rds_sg_id" {
  type = string
}
