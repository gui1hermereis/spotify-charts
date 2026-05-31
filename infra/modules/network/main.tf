resource "docker_network" "this" {
  name = "${var.project_name}-${var.environment}-network"
}