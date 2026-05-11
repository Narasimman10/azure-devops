variable "prefix" {
  description = "prefix for all resource names"
  type        = string
  default     = "dev"
}

variable "admin_password" {
  type      = string
  sensitive = true
}