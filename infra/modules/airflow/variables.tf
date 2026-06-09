variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "network_name" {
  type = string
}

variable "dags_path" {
  type = string
}

variable "postgres_user" {
  type      = string
  sensitive = true
}

variable "postgres_password" {
  type      = string
  sensitive = true
}

variable "postgres_db" {
  type = string
}

variable "postgres_host" {
  type = string
}

variable "postgres_port" {
  type = number
}

variable "airflow_user" {
  type = string
}

variable "airflow_password" {
  type      = string
  sensitive = true
}

variable "airflow_email" {
  type = string
}

variable "airflow_fernet_key" {
  type      = string
  sensitive = true
}