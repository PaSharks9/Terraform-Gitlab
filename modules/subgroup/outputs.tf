output "id" {
  description = "ID numerico del sottogruppo (usalo come namespace_id dei progetti)."
  value       = gitlab_group.this.id
}

output "full_path" {
  description = "Full path del sottogruppo (es. 'gruppo-radice/team-platform')."
  value       = gitlab_group.this.full_path
}

output "web_url" {
  description = "URL web del sottogruppo."
  value       = gitlab_group.this.web_url
}
