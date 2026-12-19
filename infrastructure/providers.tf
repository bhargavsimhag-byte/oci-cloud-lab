variable "private_key_path"{
	type = string
}


provider "oci" {
  config_file_profile = "DEFAULT"
  private_key_path    = var.private_key_path
}
