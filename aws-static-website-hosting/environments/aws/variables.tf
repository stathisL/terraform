variable "project_name" {
  description = "The project name."
  type        = string
  default     = "terraform-static-site"
}

variable "bucket_prefix" {
  description = "Prefix for the S3 website bucket."
  type        = string
  default     = "terraform-static-site"
}
