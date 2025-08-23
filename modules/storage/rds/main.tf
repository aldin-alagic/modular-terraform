resource "aws_db_instance" "this" {
  identifier        = var.identifier
  engine            = var.engine
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  db_name           = var.db_name
  username          = var.username
  password          = var.password

  allocated_storage      = var.allocated_storage
  storage_type           = var.storage_type
  storage_throughput     = var.storage_throughput
  storage_encrypted      = var.storage_encrypted
  vpc_security_group_ids = var.vpc_security_group_ids
  publicly_accessible    = var.publicly_accessible

  maintenance_window      = var.maintenance_window
  backup_retention_period = var.backup_retention_period

  skip_final_snapshot      = var.skip_final_snapshot
  final_snapshot_identifier = "${var.identifier}-final"

  tags = var.db_instance_tags
}
