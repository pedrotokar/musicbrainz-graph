output "public_ip" {
  description = "Endereço IP público estático da VM."
  value       = azurerm_public_ip.main.ip_address
}

output "fqdn" {
  description = "Domínio gratuito gerado pela Azure (use como DOMAIN no .env)."
  value       = azurerm_public_ip.main.fqdn
}

output "app_url" {
  description = "URL pública da aplicação com HTTPS automático via Caddy."
  value       = "https://${azurerm_public_ip.main.fqdn}"
}

output "ssh_command" {
  description = "Comando para acessar a VM via SSH."
  value       = "ssh ${var.admin_username}@${azurerm_public_ip.main.fqdn}"
}
