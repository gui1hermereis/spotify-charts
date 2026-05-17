variable "minio_root_user" {
  description = "Usuário root do MinIO"
  type        = string
}

variable "minio_root_password" {
  description = "Senha root do MinIO"
  type        = string
  sensitive   = true
}

variable "minio_region" {
  description = "Região usada pelo MinIO"
  type        = string
  default     = "us-east-1"
}

variable "minio_endpoint" {
  description = "Endpoint do MinIO"
  type        = string
}

variable "minio_bucket" {
  description = "Nome do bucket no MinIO"
  type        = string
}