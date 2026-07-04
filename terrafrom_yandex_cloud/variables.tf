variable "virtual_machines" {
  description = "Описание виртуальных машин"
  type = map(object({ # Тип данных карта, хранящая пары "ключ:значение"
    # Ключ задаётся в terrafrom.tfvars, а значением является объект с такими полями:
    vm_name = string
    vm_desc = string
    vm_cpu = number
    ram = number
    disk = number
    disk_name = string
    template = string
  }))
  default = {} # Значение по умолчанию, если переменная не объявлена в terrafrom.tfvars
}
