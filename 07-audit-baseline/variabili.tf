variable "region" {
  description = "Regione AWS dove creare la risorsa"
  type        = string
  default     = "us-east-1"
}

variable "project" {
  description = "Nome breve del progetto, usato nei nomi delle risorse"
  type        = string
  default     = "audit-baseline"
}

variable "trail_name" {
  description = "Nome del trail di CloudTrail"
  type        = string
  default     = "audit-baseline-trail"
}

variable "alert_email" {
  description = "Email che riceve gli allarmi" #si imposta in terraform.tfvars
  type        = string
}

variable "enable_guardduty" {
  type    = bool
  default = false
}