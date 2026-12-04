data "aws_caller_identity" "current" {}

locals {
  account_id = data.aws_caller_identity.current.account_id

  # L'ARN del trail lo scriviamo a mano: le policy di chiave e bucket devono,citare il trail, e il trail cita chiave e bucket. 
  # Se usassimo aws_cloudtrail.audit.arn avremmo una dipendenza circolare.

  trail_arn         = "arn:aws:cloudtrail:${var.region}:${local.account_id}:trail/${var.trail_name}"
  trail_context_arn = "arn:aws:cloudtrail:*:${local.account_id}:trail/*"
}
