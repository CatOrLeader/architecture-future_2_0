variable "name" {
  type        = string
  description = "Имя ВМ и префикс ресурсов стенда."
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{0,9}[a-z0-9]$", var.name))
    error_message = "Имя должно содержать от 2 до 11 символов, чтобы имя сетевого моста уместилось в 15 символов."
  }
}

variable "image" {
  type        = string
  description = "Локальный образ ВМ Incus с агентом и DHCP."
}

variable "subnet" {
  type        = string
  description = "Свободная подсеть IPv4 в формате CIDR."
  validation {
    condition     = can(cidrnetmask(var.subnet)) && can(cidrhost(var.subnet, 3))
    error_message = "Нужна подсеть IPv4 с адресами для шлюза и ВМ."
  }
}

variable "vcpu" {
  type        = number
  description = "Число виртуальных процессоров."
}

variable "memory_gib" {
  type        = number
  description = "Оперативная память ВМ в ГиБ."
}

variable "root_gib" {
  type        = number
  description = "Размер системного диска в ГиБ."
}

variable "data_gib" {
  type        = number
  description = "Размер отдельного диска для данных в ГиБ."
}
