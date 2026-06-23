# -----------------------------------------------------------------------------
# PROGETTI
# -----------------------------------------------------------------------------
# Cicla sull'inventario (local.projects). Ogni progetto viene creato dentro il
# sottogruppo indicato dal campo "subgroup" (= chiave in local.subgroups).
# Terraform capisce da solo l'ordine: prima i sottogruppi, poi i progetti.
module "projects" {
  source   = "./modules/project"
  for_each = local.projects

  name         = each.value.name
  path         = each.key
  namespace_id = module.subgroups[each.value.subgroup].id
  # visibility_level e description usano i default sicuri del modulo.
}
