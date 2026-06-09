variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "network_name" {
  type = string
}

variable "nifi_username" {
  type = string
}

variable "nifi_password" {
  type      = string
  sensitive = true
}