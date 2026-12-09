variable "subscription_id" {
  description = "ID da assinatura Azure (veja com: az account show --query id -o tsv). Opcional se ARM_SUBSCRIPTION_ID estiver definida."
  type        = string
  default     = null
}

variable "location" {
  description = "Região da Azure onde os recursos serão criados (ex: eastus, eastus2, brazilsouth)."
  type        = string
  default     = "eastus"
}

variable "resource_group_name" {
  description = "Nome do Resource Group na Azure."
  type        = string
  default     = "musicbrainz-rg"
}

variable "vm_name" {
  description = "Nome da máquina virtual."
  type        = string
  default     = "musicbrainz-vm"
}

variable "dns_label" {
  description = "Prefixo DNS único na região (gera <dns_label>.<location>.cloudapp.azure.com para HTTPS automático com Caddy)."
  type        = string
}

variable "vm_size" {
  description = "SKU da VM (Standard_B2s = 2 vCPU / 4 GB RAM; Standard_B2ms = 2 vCPU / 8 GB RAM)."
  type        = string
  default     = "Standard_B2s"
}

variable "os_disk_size_gb" {
  description = "Tamanho do disco do sistema em GB (64 GB comporta o banco Neo4j atual de ~32 GB com folga)."
  type        = number
  default     = 64
}

variable "admin_username" {
  description = "Usuário SSH da VM."
  type        = string
  default     = "azureuser"
}

variable "ssh_public_key_path" {
  description = "Caminho local para a chave pública SSH (Azure aceita apenas chaves RSA)."
  type        = string
  default     = "~/.ssh/id_rsa_azure.pub"
}
