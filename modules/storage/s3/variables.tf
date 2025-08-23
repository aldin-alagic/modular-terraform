variable "bucket_name" {
  description = "(Optional) The name of the bucket, must be globally unique. If omitted, Terraform will assign a random, unique name."
  type        = string
  default     = null
}

variable "force_destroy" {
  description = "Allow Terraform to delete non-empty buckets."
  type        = bool
  default     = false
}

variable "tags" {
  description = "(Optional) A mapping of tags to assign to the bucket."
  type        = map(string)
  default     = {}
}

variable "cors_rules" {
  description = "(Optional) JSON or Terraform map containing rules for Cross-Origin Resource Sharing."
  type = list(object({
    allowed_methods = list(string)
    allowed_origins = list(string)
    allowed_headers = optional(list(string), [])
    expose_headers  = optional(list(string), [])
    max_age_seconds = optional(number, 0)
  }))
  default = []
}

variable "acl" {
  description = "(Optional) The canned ACL to apply. Conflicts with `grant`."
  type        = string
  default     = null
}

variable "enable_versioning" {
  description = "Enable S3 bucket versioning."
  type        = bool
  default     = true
}

variable "sse_algorithm" {
  description = "(Optional) The server-side encryption algorithm to use, AES256 or aws:kms."
  type        = string
  default     = "AES256"
}

variable "kms_master_key_id" {
  description = "(Optional) The AWS KMS master key ID used for the SSE-KMS encryption. Required if `sse_algorithm` is aws:kms."
  type        = string
  default     = null
}

variable "object_lock_enabled" {
  description = "(Optional) Indicates whether this bucket has an Object Lock configuration enabled. Can only be set at creation."
  type        = bool
  default     = false
}
