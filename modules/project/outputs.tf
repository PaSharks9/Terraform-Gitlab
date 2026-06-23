output "id" {
  description = "ID numerico del progetto."
  value       = gitlab_project.this.id
}

output "path_with_namespace" {
  description = "Path completo del progetto (es. 'gruppo/sottogruppo/progetto')."
  value       = gitlab_project.this.path_with_namespace
}

output "web_url" {
  description = "URL web del progetto."
  value       = gitlab_project.this.web_url
}

output "http_url_to_repo" {
  description = "URL HTTP del repository git."
  value       = gitlab_project.this.http_url_to_repo
}

output "ssh_url_to_repo" {
  description = "URL SSH del repository git."
  value       = gitlab_project.this.ssh_url_to_repo
}
