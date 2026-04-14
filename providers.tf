terraform {
  required_version = ">= 1.0.7"

  required_providers {
    bytepluscc = {
      source  = "byteplus-sdk/bytepluscc"
      version = "0.0.27"
    }
  }
}

provider "bytepluscc" {
  access_key = "<your BytePlus Access Key>"
  secret_key = "<your BytePlus Secret Key>"
  region = var.region
}
