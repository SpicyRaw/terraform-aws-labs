output "bucket_log" {
  description = "Bucket S3 che contiene i log di CloudTrail"
  value       = aws_s3_bucket.logs.id
}
output "trail_arn" {
  description = "ARN del trail CloudTrail"
  value       = aws_cloudtrail.audit.arn
}
output "kms_key_arn" {
  description = "ARN della chiave KMS dei log"
  value       = aws_kms_key.audit.arn
}
output "sns_topic_arn" {
  description = "ARN del topic SNS degli allarmi"
  value       = aws_sns_topic.alerts.arn
}
output "guardduty_detector_id" {
  description = "ID del detector GuardDuty (serve per i finding di test)"
  value       = one(aws_guardduty_detector.main[*].id)
}