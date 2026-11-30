variable "bucket_name" {
  description = "The bucket name for the web page."
  type        = string
}

variable "website_directory" {
  description = "Path to the directory containing HTML files."
  type        = string
}

variable "index_file" {
  description = "Default website document."
  type        = string
  default     = "index.html"
}

variable "error_file" {
  description = "Website error document."
  type        = string
  default     = "error.html"
}
