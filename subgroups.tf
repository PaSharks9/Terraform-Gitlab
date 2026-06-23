# -----------------------------------------------------------------------------
# SOTTOGRUPPI
# -----------------------------------------------------------------------------
# Un'unica chiamata al modulo che CICLA sull'inventario (local.subgroups):
# crea un sottogruppo per ogni voce. Per aggiungerne uno NON si tocca questo
# file: si aggiunge una voce in inventory.tf.
module "subgroups" {
  source   = "./modules/subgroup"
  for_each = local.subgroups

  name      = each.value.name
  path      = each.key
  parent_id = data.gitlab_group.parent.id
  # visibility_level e description usano i default sicuri del modulo.
}
