output "network_name" {
  value = module.network.network_name
}

output "minio_internal_url" {
  value = module.minio_server.minio_internal_url
}

output "minio_api_url" {
  value = module.minio_server.minio_api_url
}

output "minio_console_url" {
  value = module.minio_server.minio_console_url
}

output "datalake_bucket_name" {
  value = module.datalake_buckets.bucket_name
}

output "postgres_host" {
  value = module.postgres.postgres_host
}

output "postgres_port" {
  value = module.postgres.postgres_port
}

output "airflow_webserver_url" {
  value = module.airflow.airflow_webserver_url
}

output "spark_master_url" {
  value = module.spark.spark_master_url
}

output "nifi_url" {
  value = module.nifi.nifi_url
}