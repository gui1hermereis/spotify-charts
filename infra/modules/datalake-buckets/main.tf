  resource "terraform_data" "create_datalake_bucket" {
    input = {
      bucket_name          = var.datalake_bucket_name
      minio_ready          = var.minio_ready
      minio_container_name = var.minio_container_name
      network_name         = var.network_name
    }

    provisioner "local-exec" {
      command = <<EOT
        docker run --rm \
          --network ${var.network_name} \
          -e MC_HOST_local=http://${var.minio_root_user}:${var.minio_root_password}@${var.minio_container_name}:9000 \
          minio/mc:latest \
          mb --ignore-existing local/${var.datalake_bucket_name}
      EOT
    }
  }