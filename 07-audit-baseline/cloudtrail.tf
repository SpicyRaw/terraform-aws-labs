resource "aws_cloudtrail" "audit" {
  name                          = var.trail_name
  s3_bucket_name                = aws_s3_bucket.logs.id
  kms_key_id                    = aws_kms_key.audit.arn
  is_multi_region_trail         = true
  include_global_service_events = true
  enable_log_file_validation    = true
  # Terraform non vede da solo che il trail ha bisogno della policy del bucket
  depends_on = [aws_s3_bucket_policy.logs]
}