resource "terraform_data" "wait_for_postgres" {
  depends_on = [docker_container.postgres_container]

  provisioner "local-exec" {
    command = <<-EOT
      echo "Aguardando Postgres..."

      until python3 -c "import socket; s=socket.socket(); s.connect(('localhost', 5432)); s.close()" 2>/dev/null; do
        sleep 2
      done

      echo "Postgres pronto!"
    EOT
  }
}