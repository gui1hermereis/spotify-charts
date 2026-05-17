output "bucket_name" {
  description = "Nome do bucket criado no MinIO"
  value       = minio_s3_bucket.spotify_data_lake.bucket
}