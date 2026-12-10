terraform {
  required_providers {
    aws = { source = "hashicorp/aws", version = "~> 5.0" }
  }
}
variable "region" { default = "eu-central-1" } # usa la stessa dei tuoi lab
variable "my_ip" {}
variable "public_key_path" {
  description = "Percorso della chiave pubblica SSH"
  type        = string
}
provider "aws" { region = var.region }

data "aws_ssm_parameter" "al2023" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}
resource "aws_key_pair" "lab" {
  key_name   = "ansible-lab"
  public_key = file(var.public_key_path)
}
resource "aws_security_group" "ssh" {
  name = "ansible-lab-ssh"
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = [var.my_ip]
  }
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "node" {
  count                  = 2
  ami                    = data.aws_ssm_parameter.al2023.value
  instance_type          = "t3.micro"
  key_name               = aws_key_pair.lab.key_name
  vpc_security_group_ids = [aws_security_group.ssh.id]
  metadata_options { http_tokens = "required" }
  root_block_device { encrypted = true }
  tags = { Name = "ansible-node-${count.index}" }
}
output "ips" { value = aws_instance.node[*].public_ip }