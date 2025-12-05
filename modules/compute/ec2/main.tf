locals {
  merged_tags = merge(
    var.name == null ? {} : { Name = var.name },
    var.tags
  )
}

resource "aws_instance" "this" {
  ami                         = var.ami
  instance_type               = var.instance_type

  subnet_id                   = var.subnet_id
  vpc_security_group_ids      = var.vpc_security_group_ids
  associate_public_ip_address = var.associate_public_ip_address

  key_name                    = var.key_name
  iam_instance_profile        = var.iam_instance_profile

  user_data                   = var.user_data
  user_data_base64            = var.user_data_base64

  disable_api_termination     = var.disable_api_termination
  monitoring                  = var.monitoring
  ebs_optimized               = var.ebs_optimized

  root_block_device {
    volume_size           = var.root_volume_size
    volume_type           = var.root_volume_type
    iops                  = var.root_volume_iops
    throughput            = var.root_volume_throughput
    delete_on_termination = var.root_delete_on_termination
    encrypted             = var.root_encrypted
    kms_key_id            = var.root_kms_key_id
    tags                  = var.volume_tags
  }

  dynamic "ebs_block_device" {
    for_each = var.additional_ebs_volumes
    content {
      device_name           = ebs_block_device.value.device_name
      volume_size           = ebs_block_device.value.volume_size
      volume_type           = try(ebs_block_device.value.volume_type, "gp3")
      iops                  = try(ebs_block_device.value.iops, null)
      throughput            = try(ebs_block_device.value.throughput, null)
      encrypted             = try(ebs_block_device.value.encrypted, null)
      kms_key_id            = try(ebs_block_device.value.kms_key_id, null)
      delete_on_termination = try(ebs_block_device.value.delete_on_termination, true)
      tags                  = var.volume_tags
    }
  }

  metadata_options {
    http_tokens   = var.enable_imds_v2 ? "required" : "optional"
    http_endpoint = "enabled"
  }

  tags = local.merged_tags
}
