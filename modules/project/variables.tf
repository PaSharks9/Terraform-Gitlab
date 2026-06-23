# -----------------------------------------------------------------------------
# Input del modulo "project"
# -----------------------------------------------------------------------------

variable "name" {
  description = "Nome del progetto."
  type        = string
}

variable "namespace_id" {
  description = "ID del namespace (gruppo o sottogruppo) in cui creare il progetto."
  type        = number
}

variable "path" {
  description = "Path (slug URL) del progetto. Se null, GitLab lo deriva dal nome."
  type        = string
  default     = null
}

variable "description" {
  description = "Descrizione del progetto."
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

variable "default_branch" {
  description = "Branch di default. Deve esistere: con initialize_with_readme = true viene creato."
  type        = string
  default     = "main"
}

variable "initialize_with_readme" {
  description = "Crea un commit iniziale con README cosi' il default_branch esiste subito."
  type        = bool
  default     = true
}

# Livelli di accesso alle feature del progetto: disabled | private | enabled.
variable "issues_access_level" {
  description = "Visibilita' della sezione Issues."
  type        = string
  default     = "enabled"
}

variable "merge_requests_access_level" {
  description = "Visibilita' delle Merge Request."
  type        = string
  default     = "enabled"
}

variable "wiki_access_level" {
  description = "Visibilita' della Wiki."
  type        = string
  default     = "enabled"
}

# NOTA: i membri NON sono gestiti qui. L'accesso ai progetti e' gestito tramite
# SAML Group Links (ereditato dai gruppi), fuori da Terraform.

variable "ci_variables" {
  description = "Variabili CI/CD del progetto. Chiave della mappa = nome (key) della variabile. Opzionale."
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
