resource "terraform_data" "wait_for_minio" {
  depends_on = [
    docker_container.minio_container
  ]

  provisioner "local-exec" {
    command = <<EOT
      until curl -f http://127.0.0.1:9000/minio/health/live; do
        echo "Waiting for MinIO..."
        sleep 2
      done
    EOT
  }
}