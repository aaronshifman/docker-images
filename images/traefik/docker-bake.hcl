target "docker-metadata-action" {}

variable "IMAGE" {
  default = "traefik"
}

variable "VERSION" {
  // renovate-attachment: depName=traefik/traefik
  default = "v3.8.3"
}

variable "SRC_SHA256" {
  default = "9d16fbe0c59d93bb009ec42270ec87211a9ebe48e87c35fd3e3f08b0c5bb0bbd"
}

group "default" {
  targets = [ "image" ]
}

target "image" {
  inherits = ["docker-metadata-action"]
  args = {
    VERSION    = "${VERSION}"
    SRC_SHA256 = "${SRC_SHA256}"
  }
  tags = ["${IMAGE}:${VERSION}"]
  labels = {
    "org.opencontainers.image.description": "Minimal traefik image"
  }
  platforms = [
    "linux/amd64",
    "linux/arm64"
  ]
}
