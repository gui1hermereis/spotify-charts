resource "terraform_data" "wait_for_minio" {
  depends_on = [docker_container.minio_container]

  provisioner "local-exec" {
    command = <<-EOT
      echo "Aguardando MinIO..."

      until curl -sf http://localhost:9000/minio/health/live > /dev/null; do
        sleep 2
      done

      echo "MinIO pronto!"
    EOT
  }
}