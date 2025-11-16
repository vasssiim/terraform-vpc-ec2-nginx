
output "instance_public_ip" {
  description = "value"
    value       = aws_instance.my-nginx.public_ip
}

output "instance_url" {
    description = "URL to access the NGINX server"
        value       = "http://${aws_instance.my-nginx.public_ip}"     
}