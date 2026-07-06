output "east_instance_public_ip" {
  value = aws_instance.east_instance.public_ip
}
output "east_instance_instance_state" {
  value = aws_instance.east_instance.instance_state
}

output "west_instance_public_ip" {
  value = aws_instance.west_instance.public_ip
}
output "west_instance_instance_state" {
  value = aws_instance.west_instance.instance_state
}