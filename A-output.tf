output "lb_dns_name" {
  value       = aws_lb.lb_tf.dns_name
  description = "The DNS name of the Load Balancer."
}