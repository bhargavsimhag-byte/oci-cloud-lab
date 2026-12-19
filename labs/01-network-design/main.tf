resource "terraform_data" "network_design" {
  input = {
    vcn             = var.vcn_cidr
    public_subnet   = cidrsubnet(var.vcn_cidr, 8, 1)
    app_subnet      = cidrsubnet(var.vcn_cidr, 8, 2)
    database_subnet = cidrsubnet(var.vcn_cidr, 8, 3)
  }

}

output "network_configuration" {
  value = terraform_data.network_design.output
}
