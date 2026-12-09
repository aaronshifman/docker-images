target "docker-metadata-action" {}

variable "IMAGE" {
  default = "traefik"
}

variable "VERSION" {
  // renovate-attachment: depName=traefik/traefik
  default = "v3.7.21"
}

variable "SRC_SHA256" {
  default = "a63e9220416c7c409227088b1008f1f2f01d24fb70fd629e579c63b77cdcf9dc"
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
