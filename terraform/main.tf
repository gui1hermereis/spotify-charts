terraform {
  required_providers {
    minio = {
      source  = "aminueza/minio"
      version = ">= 3.0.0"
    }
  }
}

provider "minio" {
  minio_server   = var.minio_endpoint
  minio_region   = var.minio_region
  minio_user     = var.minio_root_user
  minio_password = var.minio_root_password
}

resource "minio_s3_bucket" "spotify_data_lake" {
  bucket = var.minio_bucket
  acl    = "private"
}