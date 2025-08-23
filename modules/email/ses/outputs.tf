output "ses_domain_identity_arn" {
  value = aws_ses_domain_identity.domain_identity.arn
}

output "ses_email_identity_arn" {
  value = aws_ses_email_identity.email_identity.arn
}