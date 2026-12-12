terraform {
  required_version = ">= 1.5, < 2.0"

  required_providers {
    incus = {
      source  = "lxc/incus"
      version = "1.2.1"
    }
  }
}

provider "incus" {
  default_remote = "local"
}

resource "incus_network" "reports" {
  name = "${var.name}-net"
  type = "bridge"

  config = {
    "ipv4.address" = "${cidrhost(var.subnet, 1)}/${split("/", var.subnet)[1]}"
    "ipv4.dhcp"    = "true"
    "ipv4.nat"     = "true"
    "ipv6.address" = "none"
  }
}

resource "incus_storage_pool" "reports" {
  name   = "${var.name}-pool"
  driver = "dir"
}

resource "incus_storage_volume" "data" {
  name         = "${var.name}-data"
  pool         = incus_storage_pool.reports.name
  content_type = "block"

  config = {
    size = "${var.data_gib}GiB"
  }
}

resource "incus_instance" "reports" {
  name     = var.name
  type     = "virtual-machine"
  image    = var.image
  profiles = []

  config = {
    "limits.cpu"          = tostring(var.vcpu)
    "limits.memory"       = "${var.memory_gib}GiB"
    "security.secureboot" = "false"
  }

  device {
    name = "root"
    type = "disk"
    properties = {
      path = "/"
      pool = incus_storage_pool.reports.name
      size = "${var.root_gib}GiB"
    }
  }

  device {
    name = "data"
    type = "disk"
    properties = {
      pool   = incus_storage_pool.reports.name
      source = incus_storage_volume.data.name
    }
  }

  device {
    name = "eth0"
    type = "nic"
    properties = {
      network = incus_network.reports.name
    }
  }

  wait_for {
    type = "ipv4"
  }
}
