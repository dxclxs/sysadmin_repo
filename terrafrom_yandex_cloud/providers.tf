terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  service_account_key_file = "/home/s14754482/terrafrom_yandex_cloud/key.json"
  cloud_id = "b1g6eehh8pfjs04rndn9" 
  folder_id = "b1gqqlip9k19a30lb8gh"
  zone = "ru-centra1-a"
}
