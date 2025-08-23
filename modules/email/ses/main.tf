resource "aws_ses_domain_identity" "domain_identity" {
  domain = var.domain
}

resource "aws_ses_domain_dkim" "domain_dkim" {
  domain = aws_ses_domain_identity.domain_identity.domain
  depends_on = [ aws_ses_domain_identity.domain_identity ]
}

resource "aws_ses_email_identity" "email_identity" {
  email = var.email
}