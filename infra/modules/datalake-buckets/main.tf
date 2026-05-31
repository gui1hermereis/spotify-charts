resource "minio_s3_bucket" "spotify_charts_datalake" {
  bucket = var.datalake_bucket_name
  acl = "private"
}