# -----------------------------------------------------------------------------
# Sottogruppo = una risorsa gitlab_group con parent_id valorizzato.
# I membri NON sono gestiti qui (l'accesso e' gestito via SAML Group Links).
# -----------------------------------------------------------------------------
resource "gitlab_group" "this" {
  name             = var.name
  path             = var.path
  parent_id        = var.parent_id
  description      = var.description
  visibility_level = var.visibility_level
}

resource "gitlab_group_variable" "this" {
  for_each = var.ci_variables

  group             = gitlab_group.this.id
  key               = each.key
  value             = each.value.value
  masked            = each.value.masked
  protected         = each.value.protected
  variable_type     = each.value.variable_type
  environment_scope = each.value.environment_scope
  raw               = each.value.raw
}
