resource "yandex_compute_disk" "vm_disk" { # Создание дискового ресурса
  for_each = var.virtual_machines # Объекты переменной будут перебираться с помощью цикла
  name = each.value["disk_name"] # each.value указывает значения из поля объекта текущей итерации
  type = "network-hdd" 
  zone = "ru-central1-a"
  size = each.value["disk"]
  image_id = each.value["template"]
}

resource "yandex_vpc_network" "vm_network" { # Создание сети
  name = "network1"
}

resource "yandex_vpc_subnet" "vm_subnet" { # Создание подсети
  name = "subnet1"
  network_id = yandex_vpc_network.vm_network.id # Привязка подсети к сети. Поле .id получает Terraform при обращении к API Яндекс Облака, во время создания сети
  zone = "ru-central1-a"
  v4_cidr_blocks = ["192.168.1.0/24"] # Выделение диапазона IP-адресов
}

resource "yandex_compute_instance" "vm" { # Создание виртуальной машины
  for_each = var.virtual_machines # Здесь тоже использует цикл
  name = each.value["vm_name"]
  description = each.value["vm_desc"]
  zone = "ru-central1-a"
  
  resources { # Блок описания вычислительных мощностей
    cores = each.value["vm_cpu"]
    memory = each.value["ram"]
  }
  
  network_interface { # Блок описания сетевого интерфейса
    subnet_id = yandex_vpc_subnet.vm_subnet.id # ID подсети, полученный от API
    nat = true
  }
  
  boot_disk { # Блок описания дисковых хранилищ
    disk_id = yandex_compute_disk.vm_disk[each.key].id # ID диска текущей итерации
  }
  
  metadata = { # Блок метаданных ВМ
    ssh-keys = "ubuntu:${file("~/.ssh/cloud.pub")}" # Данный параметр определяет данные SSH, file читает содержимое файла
  }
}
