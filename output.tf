output "structurizr_saml_metadata_url" {
  description = "SAML Metadata URL for the Structurizr application in Okta"
  value       = okta_app_saml.structurizr_on_premises.metadata_url
}