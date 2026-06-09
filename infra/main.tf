module "network" {
  source = "./modules/network"

  project_name = var.project_name
  environment  = var.environment
}

module "minio_server" {
  source = "./modules/minio-server"

  project_name = var.project_name
  environment  = var.environment
  network_name = module.network.network_name

  minio_root_user     = var.minio_root_user
  minio_root_password = var.minio_root_password
}

module "datalake_buckets" {
  source = "./modules/datalake-buckets"

  datalake_bucket_name = var.datalake_bucket_name
  minio_ready          = module.minio_server.minio_ready
  minio_container_name = module.minio_server.minio_container_name
  network_name         = module.network.network_name

  minio_root_user     = var.minio_root_user
  minio_root_password = var.minio_root_password
}

module "postgres" {
  source = "./modules/postgres"

  project_name = var.project_name
  environment  = var.environment
  network_name = module.network.network_name

  postgres_user     = var.postgres_user
  postgres_password = var.postgres_password
  postgres_db       = var.postgres_db
}

module "airflow" {
  source = "./modules/airflow"

  project_name = var.project_name
  environment  = var.environment
  network_name = module.network.network_name

  dags_path = abspath("${path.root}/../dags")

  postgres_user     = var.postgres_user
  postgres_password = var.postgres_password
  postgres_db       = var.postgres_db
  postgres_host     = module.postgres.postgres_host
  postgres_port     = module.postgres.postgres_port

  airflow_user       = var.airflow_user
  airflow_password   = var.airflow_password
  airflow_email      = var.airflow_email
  airflow_fernet_key = var.airflow_fernet_key
}

module "spark" {
  source = "./modules/spark"

  project_name = var.project_name
  environment  = var.environment
  network_name = module.network.network_name

  jobs_path = abspath("${path.module}/../jobs")
}

module "nifi" {
  source = "./modules/nifi"

  project_name = var.project_name
  environment  = var.environment
  network_name = module.network.network_name

  nifi_username = var.nifi_username
  nifi_password = var.nifi_password

  depends_on = [module.network]
}