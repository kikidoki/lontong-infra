variable "env" {
  type = string
}

variable "region" {
  type    = string
  default = "ap-southeast-1"
}

variable "image_uri" {
  type        = string
  default     = "unused-after-first-apply"
  description = "Needed only for the FIRST apply (see README, 'First deploy'); CI manages the running image afterwards."
}

variable "ecr_repository_name" {
  type    = string
  default = "lontong-api"
}

variable "github_app_repo" {
  type        = string
  description = "owner/name of the lontong-stack repository (trusted to deploy)"
}

variable "alarm_email" {
  type        = string
  sensitive   = true
  description = "Email for CloudWatch alarms. Not in git: secret.auto.tfvars locally, GitHub secret ALARM_EMAIL in CI."

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.alarm_email))
    error_message = "alarm_email must be a valid email address (secret.auto.tfvars locally, TF_VAR_alarm_email in CI)."
  }
}

variable "tracking_base_url" {
  type        = string
  description = "Public frontend URL used in customer tracking links, e.g. https://lontongbandung.online"
}

variable "cors_origins" {
  type    = list(string)
  default = []
}

variable "ai_enabled" {
  type    = bool
  default = false
}

variable "lambda_memory_mb" {
  type    = number
  default = 512
}

variable "lambda_reserved_concurrency" {
  type    = number
  default = -1
}

variable "throttle_rate" {
  type    = number
  default = 50
}

variable "throttle_burst" {
  type    = number
  default = 100
}

variable "log_retention_days" {
  type    = number
  default = 14
}

variable "custom_domain_name" {
  type        = string
  description = "API hostname served through Cloudflare, e.g. api.lontongbandung.online"
}

variable "acm_certificate_arn" {
  type        = string
  description = "ACM certificate for custom_domain_name (ap-southeast-1). Not in git: secret.auto.tfvars locally, GitHub variable ACM_CERTIFICATE_ARN in CI."

  validation {
    condition     = can(regex("^arn:aws:acm:ap-southeast-1:[0-9]{12}:certificate/[0-9a-f-]{36}$", var.acm_certificate_arn))
    error_message = "acm_certificate_arn must be an ACM certificate ARN in ap-southeast-1 (secret.auto.tfvars locally, TF_VAR_acm_certificate_arn in CI)."
  }
}
