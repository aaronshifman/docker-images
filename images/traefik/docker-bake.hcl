target "docker-metadata-action" {}

variable "IMAGE" {
  default = "traefik"
}

variable "VERSION" {
  // renovate-attachment: depName=traefik/traefik
  default = "v3.8.2"
}

variable "SRC_SHA256" {
  default = "279b51c2a98afc5eb2abf25809e23b061d879ee93b74c606ea5f9bb262d9f4ad"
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
