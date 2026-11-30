resource "random_string" "suffix" {
  length  = 6
  special = false
  upper   = false
}

module "static_site" {
  source = "../../modules/static-site"

  bucket_name = "${var.bucket_prefix}-${random_string.suffix.result}"

  website_directory = abspath("${path.root}/../../static-website")
}
