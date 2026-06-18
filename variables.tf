variable "yourname" {
  description = "Identifier used to make resource names unique."
  type        = string
}

variable "location" {
  description = "Azure region for all resources."
  type        = string
  default     = "southafricanorth"
}

variable "admin_username" {
  description = "Local admin username for the VM (not a secret)."
  type        = string
  default     = "adadmin"
}

variable "my_ip" {
  description = "Your public IP in CIDR form (e.g. 203.0.113.5/32) — scopes NSG access."
  type        = string
}

variable "kv_name" {
  description = "Globally-unique Key Vault name."
  type        = string
}

variable "domain_name" {
  description = "Fully qualified AD domain name (e.g. corp.example.com)."
  type        = string
  default     = "corp.example.com"
}

variable "domain_netbios" {
  description = "NetBIOS domain name (max 15 chars)."
  type        = string
  default     = "CORP"
}

variable "tags" {
  description = "Governance tags applied to all resources."
  type        = map(string)
  default = {
    environment = "lab"
    owner       = "eli"
    managed-by  = "terraform"
    project     = "ad-vm-lab"
  }
}