variable "dotnet_version" {
  description = "The .NET version for the app service."
  type        = string
  default     = "8.0"
}

variable "http2_enabled" {
  description = "Enable HTTP/2 for the app service."
  type        = bool
  default     = true
}

variable "min_tls_version" {
  description = "The minimum TLS version to support."
  type        = string
  default     = "1.2"
}

variable "ftps_state" {
  description = "The FTPS state for the app service."
  type        = string
  default     = "Disabled"
}
variable "subscription_id" {
  type        = string
  description = "Azure Subscription ID."
}

variable "os_type" {
  type        = string
  default     = "Linux"
  description = "Operating system type for the service plans."
}

variable "sql_admin_login" {
  type        = string
  description = "SQL Server administrator login."
}

variable "sql_admin_password" {
  type        = string
  description = "SQL Server administrator password."
}

variable "hristo_ip_address" {
  type        = string
  description = "Your public IP address to allow access to SQL Server."
}

variable "groq_api_key" {
  type        = string
  description = "API key for Groq service."
}

variable "developer_object_id" {
  type        = string
  description = "Azure AD Object ID of the developer to be added as SQL Admin in the group."

}

variable "ci_cd_sp_id" {
  type        = string
  description = "Service Principal ID for CI/CD pipeline to be added as SQL Admin in the group."

}

variable "smtp_host" {
  type        = string
  description = "SMTP server host."
}
variable "smtp_port" {
  type        = number
  description = "SMTP server port."
}
variable "smtp_username" {
  type        = string
  description = "SMTP server username."
}
variable "smtp_password" {
  type        = string
  description = "SMTP server password."
}
variable "smtp_from_address" {
  type        = string
  description = "SMTP server from address."
}
variable "smtp_use_ssl" {
  type        = bool
  description = "Use SSL for SMTP."
}
variable "smtp_use_tls" {
  type        = bool
  description = "Use TLS for SMTP."
}
variable "use_default_credentials" {
  type        = bool
  description = "Use default credentials for SMTP."
}
variable "display_name" {
  type        = string
  description = "Display name for SMTP."
}
# GS-REQ-011: receives the "New submitted event" e-mails from the "Add event" form. Optional in the app: when empty,
# the notices go to smtp_from_address. Kept separate so the admin mailbox can change without a new deployment.
variable "event_submissions_admin_email" {
  type        = string
  description = "Admin e-mail for the notices about events sent from the \"Add event\" form."
}

variable "crawler_sql_connection_string" {
  type        = string
  description = "SQL Server connection string for the crawler job."
  sensitive   = true
}

variable "claude_api_key" {
  type        = string
  description = "Claude API key for the crawler job."
  sensitive   = true
}

variable "translation_enabled" {
  type        = bool
  description = "Turns on the AI translation of upcoming event titles and descriptions into English in the crawler job (GS-REQ-010)."
  default     = false
}

variable "translation_model" {
  type        = string
  description = "Claude model used by the crawler job for the English translation (GS-REQ-010)."
  default     = "claude-haiku-5-5"
}

variable "translation_max_run_minutes" {
  type        = number
  description = "Time budget in minutes of the translation step of one crawler run; caps the nightly cost (GS-REQ-010)."
  default     = 25
}

variable "crawler_image_tag" {
  type        = string
  description = "Docker image tag for the crawler job. Updated on each deployment."
  default     = "latest"
}

variable "alert_email" {
  type        = string
  description = "Email address that receives Azure Monitor alert notifications (SQL DTU/workers, App CPU, HTTP 5xx)."
}

variable "web_log_level" {
  type        = string
  default     = "Warning"
  description = "Default ILogger level for Events.Web (Logging__LogLevel__Default). Set to \"Information\" temporarily when debugging - it multiplies Log Analytics ingestion cost."
}

variable "log_daily_quota_gb" {
  type        = number
  default     = 0.2
  description = "Daily ingestion cap for the shared Log Analytics workspace (GB). ~0.16 GB/day keeps within the 5 GB/month free allowance; -1 = no cap."
}

variable "app_insights_sampling_percentage" {
  type        = number
  default     = 25
  description = "Application Insights ingestion sampling percentage (100 = keep everything)."
}
