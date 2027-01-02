output "clusters" {
  description = "Map of Log Analytics Clusters."
  value       = { for k, v in azurerm_log_analytics_cluster.cluster : k => { id = v.id, name = v.name, cluster_id = v.cluster_id } }
}

output "data_export_rules" {
  description = "Map of Log Analytics Data Export Rules."
  value       = { for k, v in azurerm_log_analytics_data_export_rule.export_rule : k => { id = v.id, name = v.name, export_rule_id = v.export_rule_id } }
}

output "query_packs" {
  description = "Map of Log Analytics Query Packs."
  value       = { for k, v in azurerm_log_analytics_query_pack.query_pack : k => { id = v.id, name = v.name } }
}

output "saved_searches" {
  description = "Map of Log Analytics Saved Searches."
  value       = { for k, v in azurerm_log_analytics_saved_search.saved_search : k => { id = v.id, name = v.name } }
}

output "workspace_tables" {
  description = "Map of configured Log Analytics Workspace Tables."
  value       = { for k, v in azurerm_log_analytics_workspace_table.table : k => { id = v.id, name = v.name } }
}
