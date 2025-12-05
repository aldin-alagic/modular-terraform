variable "name" {
  description = "(Optional) Name tag for the instance."
  type        = string
  default     = null
}

variable "ami" {
  description = "AMI ID to launch."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type, for example t3.micro."
  type        = string
}

variable "subnet_id" {
  description = "(Optional) Subnet ID where to place the instance."
  type        = string
  default     = null
}

variable "vpc_security_group_ids" {
  description = "(Optional) List of security group IDs to attach to the instance."
  type        = list(string)
  default     = []
}

variable "associate_public_ip_address" {
  description = "(Optional) Associate a public IP, only valid in a subnet that maps public IPs."
  type        = bool
  default     = null
}

variable "key_name" {
  description = "(Optional) Name of the SSH key pair to attach."
  type        = string
  default     = null
}

variable "iam_instance_profile" {
  description = "(Optional) Name of an IAM instance profile to attach."
  type        = string
  default     = null
}

variable "user_data" {
  description = "(Optional) User data script to run at boot."
  type        = string
  default     = null
}

variable "user_data_base64" {
  description = "(Optional) Base64 encoded user data. Use one of user_data or user_data_base64, not both."
  type        = string
  default     = null
}

variable "disable_api_termination" {
  description = "(Optional) If true, protects the instance from API termination."
  type        = bool
  default     = false
}

variable "monitoring" {
  description = "(Optional) Enable detailed CloudWatch monitoring."
  type        = bool
  default     = false
}

variable "ebs_optimized" {
  description = "(Optional) Enable EBS optimization when supported by instance type."
  type        = bool
  default     = null
}

variable "root_volume_size" {
  description = "(Optional) Size of root volume in GB."
  type        = number
  default     = null
}

variable "root_volume_type" {
  description = "(Optional) Root volume type, gp3 gp2 io1 io2 sc1 st1 standard."
  type        = string
  default     = null
}

variable "root_volume_iops" {
  description = "(Optional) IOPS for the root volume, required for io1 io2, optional for gp3."
  type        = number
  default     = null
}

variable "root_volume_throughput" {
  description = "(Optional) Throughput in MiB s for gp3 root volume."
  type        = number
  default     = null
}

variable "root_delete_on_termination" {
  description = "(Optional) Whether to delete the root volume on instance termination."
  type        = bool
  default     = true
}

variable "root_encrypted" {
  description = "(Optional) Encrypt the root volume."
  type        = bool
  default     = null
}

variable "root_kms_key_id" {
  description = "(Optional) KMS key ID or ARN for root volume encryption."
  type        = string
  default     = null
}

variable "additional_ebs_volumes" {
  description = "(Optional) List of extra EBS volumes to attach."
  type = list(object({
    device_name           = string
    volume_size           = number
    volume_type           = optional(string, "gp3")
    iops                  = optional(number)
    throughput            = optional(number)
    encrypted             = optional(bool)
    kms_key_id            = optional(string)
    delete_on_termination = optional(bool, true)
  }))
  default = []
}

variable "enable_imds_v2" {
  description = "(Optional) Require IMDSv2 by setting http_tokens to required."
  type        = bool
  default     = true
}

variable "tags" {
  description = "(Optional) Tags to apply to the instance."
  type        = map(string)
  default     = {}
}

variable "volume_tags" {
  description = "(Optional) Tags to apply to EBS volumes created by this module."
  type        = map(string)
  default     = {}
}


