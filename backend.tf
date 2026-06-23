# -----------------------------------------------------------------------------
# STATO DI TERRAFORM
# -----------------------------------------------------------------------------
# Per ora lo stato e' LOCALE: viene salvato nel file ./terraform.tfstate.
# Va benissimo per imparare, MA quel file puo' contenere segreti: non committarlo
# (vedi .gitignore).
#
# QUANDO VORRAI passare allo stato gestito da GitLab (consigliato: lock automatico,
# condivisibile in team), scommenta il blocco qui sotto e segui la sezione
# "Migrazione dello stato su GitLab" del README.
#
# terraform {
#   backend "http" {
#     # Solo impostazioni statiche qui. Gli indirizzi e le credenziali vengono
#     # passati con -backend-config (file backend.hcl) e/o variabili d'ambiente
#     # TF_HTTP_USERNAME / TF_HTTP_PASSWORD. Vedi README.
#     lock_method    = "POST"
#     unlock_method  = "DELETE"
#     retry_wait_min = 5
#   }
# }
