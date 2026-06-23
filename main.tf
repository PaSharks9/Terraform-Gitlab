# -----------------------------------------------------------------------------
# Punto di partenza: recuperiamo il gruppo radice GIA' esistente su GitLab.
# Il suo ID viene usato come parent_id dei sottogruppi.
#
# Nota: questo gruppo NON viene creato da Terraform (non lo gestiamo qui), viene
# solo "letto". Sotto di esso creeremo sottogruppi e progetti.
# -----------------------------------------------------------------------------
data "gitlab_group" "parent" {
  full_path = var.parent_group_path
}
