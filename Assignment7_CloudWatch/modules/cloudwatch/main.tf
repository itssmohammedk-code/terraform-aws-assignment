variable "instance_id" { type = string }
variable "cpu_threshold" { type = number }

resource "aws_cloudwatch_metric_alarm" "cpu_alarm" {
  alarm_name          = "CPU-Utilization-High-${var.instance_id}"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods  = 2
  metric_name         = "CPUUtilization"
  namespace           = "AWS/EC2"
  period              = 120
  statistic           = "Average"
  threshold           = var.cpu_threshold
  alarm_description   = "Alarm when CPU exceeds threshold"
  
  dimensions = {
    InstanceId = var.instance_id
  }
}

output "alarm_name" { value = aws_cloudwatch_metric_alarm.cpu_alarm.alarm_name }
