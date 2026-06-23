# -----------------------------------------------------------------------------
# Variabili di root
# -----------------------------------------------------------------------------

variable "gitlab_base_url" {
  description = "Endpoint API di GitLab. Per GitLab.com lascia il default; per self-managed/Dedicated usa https://gitlab.example.com/api/v4/ (deve finire con /)."
  type        = string
  default     = "https://gitlab.com/api/v4/"
}

variable "parent_group_path" {
  description = "Full path del gruppo di primo livello GIA' ESISTENTE sotto cui creare sottogruppi e progetti (es. 'la-mia-azienda' oppure 'la-mia-azienda/piattaforma')."
  type        = string
}
