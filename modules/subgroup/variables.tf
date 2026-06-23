# -----------------------------------------------------------------------------
# Input del modulo "subgroup"
# -----------------------------------------------------------------------------

variable "name" {
  description = "Nome visualizzato del sottogruppo."
  type        = string
}

variable "path" {
  description = "Path (slug usato nell'URL) del sottogruppo, es. 'team-platform'."
  type        = string
}

variable "parent_id" {
  description = "ID numerico del gruppo padre sotto cui creare il sottogruppo."
  type        = number
}

variable "description" {
  description = "Descrizione del sottogruppo."
  type        = string
  default     = ""
}

variable "visibility_level" {
  description = "Visibilita': private, internal o public."
  type        = string
  default     = "private"

  validation {
    condition     = contains(["private", "internal", "public"], var.visibility_level)
    error_message = "visibility_level deve essere uno tra: private, internal, public."
  }
}

# NOTA: i membri NON sono gestiti qui. L'accesso ai gruppi e' gestito tramite
# SAML Group Links, fuori da Terraform, per evitare conflitti (drift).

variable "ci_variables" {
  description = <<-EOT
    Variabili CI/CD a livello di gruppo (ereditate dai progetti del gruppo).
    Chiave della mappa = nome (key) della variabile. Opzionale.
  EOT
  type = map(object({
    value             = string
    masked            = optional(bool, false)
    protected         = optional(bool, false)
    variable_type     = optional(string, "env_var") # env_var | file
    environment_scope = optional(string, "*")
    raw               = optional(bool, false)
  }))
  default = {}
}
