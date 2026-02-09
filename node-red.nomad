variable "update" {
  type = bool
  default = false
}
job "node-red" {
  datacenters = ["homelab"]
  type        = "service"

  group "app" {
    count = 1

    network {
      port "http" {
        to = 1880
      }
    }

    task "server" {
      driver = "docker"

      config {
        image = "nodered/node-red:latest"
        force_pull = var.update
        ports = ["http"]
        volumes = [
          "/mnt/storage/node-red:/data"
        ]
      }

      env {
        TZ   = "America/New_York"
        PUID = "1000"
        PGID = "1000"
      }

      user = "1000:1000"

      service {
        name = "node-red"
        port = "http"
        tags = [
          "traefik.enable=true",
          "traefik.http.routers.node-red.rule=Host(`node-red.lab.sellingtron.com`)",
          "traefik.http.routers.node-red.entrypoints=websecure",
          "traefik.http.routers.node-red.tls.certresolver=letsencrypt"
        ]
      }

      resources {
        cpu    = 500
        memory = 1024
      }
    }
  }
}
