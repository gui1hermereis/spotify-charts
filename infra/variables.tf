variable "project_name" {
  type        = string
  description = "Nome do projeto"
}

variable "environment" {
  type        = string
  description = "Ambiente (dev, hom, prod)"
}

variable "minio_root_user" {
  type        = string
  description = "Usuário root do MinIO"
  sensitive   = true
}

variable "minio_root_password" {
  type        = string
  description = "Senha root do MinIO"
  sensitive   = true
}

variable "minio_server" {
  type        = string
  description = "Endpoint usado pelo provider MinIO"
  default     = "127.0.0.1:9000"
}

variable "datalake_bucket_name" {
  type        = string
  description = "Nome do bucket principal do Data Lake"
}

variable "postgres_user" {
  type        = string
  description = "Usuário do Postgres"
}

variable "postgres_password" {
  type        = string
  description = "Senha do Postgres"
  sensitive   = true
}

variable "postgres_db" {
  type        = string
  description = "Database do Postgres"
}

variable "airflow_user" {
  type        = string
  description = "Usuário do airflow"
}

variable "airflow_password" {
  type        = string
  description = "Senha do airflow"
  sensitive   = true
}

variable "airflow_email" {
  type        = string
  description = "Email do airflow"
}

variable "airflow_fernet_key" {
  type        = string
  description = "Fernet key do airflow"
  sensitive   = true
}

variable "nifi_username" {
  type = string
  description = "Usuário do NiFi"
}

variable "nifi_password" {
  type      = string
  description = "Senha do NiFi"
  sensitive = true
}