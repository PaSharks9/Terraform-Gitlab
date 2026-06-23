# -----------------------------------------------------------------------------
# Configurazione del provider GitLab
# -----------------------------------------------------------------------------
# AUTENTICAZIONE (importante):
#   - NON scrivere mai il token qui dentro. Il provider lo legge dalla variabile
#     d'ambiente GITLAB_TOKEN. Prima di lanciare terraform esegui:
#         export GITLAB_TOKEN="glpat-xxxxxxxxxxxxxxxxxxxx"
#   - Usa un Personal Access Token (o un Service Account) con scope "api" e ruolo
#     Owner/Maintainer sul gruppo radice. I Project/Group Access Token hanno
#     permessi piu' limitati e possono dare errori su alcune risorse.
provider "gitlab" {
  # base_url puo' arrivare anche da GITLAB_BASE_URL.
  # Per GitLab.com va bene il default; per self-managed/Dedicated cambialo.
  base_url = var.gitlab_base_url
}
