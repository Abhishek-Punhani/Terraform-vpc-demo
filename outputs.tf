output "public_ec2_public_ip" {
  value = aws_eip.tf_demo_eip.public_ip
}

output "public_ec2_public_dns" {
  value = aws_eip.tf_demo_eip.public_dns
}
