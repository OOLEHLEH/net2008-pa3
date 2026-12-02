terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "pa3_net" {
  name = "pa3-net"

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_volume" "pa3_out" {
  name = "pa3-out"

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_container" "pa3_app" {
  name     = "pa3-app"
  image    = "net2008-pa3:1.0"
  must_run = false

  command = ["/data/access.log", "/out"]

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  mounts {
    type      = "bind"
    source    = abspath("../data")
    target    = "/data"
    read_only = true
  }

  mounts {
    type   = "volume"
    source = docker_volume.pa3_out.name
    target = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_container" "pa3_report" {
  name  = "pa3-report"
  image = "debian:bookworm-slim"

  command = ["sleep", "infinity"]

  networks_advanced {
    name = docker_network.pa3_net.name
  }

  ports {
    internal = 80
    external = var.report_port
  }

  mounts {
    type   = "volume"
    source = docker_volume.pa3_out.name
    target = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}