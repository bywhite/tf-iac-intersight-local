# ==========================================================================================
# The purpose of this module is to create a az of Multiple IMM Domains
# The az is similar to a VPC in that it has shared networks & storage
# The az uses a common set of large pools of identifiers (UUID, MAC, WWNN, WWPN, IMC-IP's)
#     - az-domain config files define each IMM domain
#     - az-pools config file defines the az-wide identity pools
#     - az-srvt config files create server templates for deriving server profiles
# ------------------------------------------------------------------------------------------


terraform {

  # backend "remote" {
  #   organization = "bywhite"

  #   workspaces {
  #     name = "iac-intersight-az01"
  #   }
  # }

    #Setting required version "=" to eliminate any future adverse behavior without testing first
    required_providers {
        intersight = {
            source = "CiscoDevNet/intersight"
            version = "=1.0.66"
        }
    }
}

# Export the apikey and secretkey to the Mac's local environment variable in the terminal window as follows
# export TF_VAR_apikey=69b032cd75646133012ec960/69b032cd75646133012ec964/69b03331756461320176d1cb
# export TF_VAR_secretkey=`cat ../../secretkey.txt`
# ID's and Passwords can be stored securely in Terraform Cloud
provider "intersight" {
    apikey = var.apikey
    secretkey = var.secretkey
    endpoint = var.endpoint
}

#Organizations should be created manually in Intersight and changed below for each Data Center
# Example Use:  org_moid = data.intersight_organization_organization.my_org.id
data "intersight_organization_organization" "my_org" {
    name = var.organization
}

# Other IMM Code Examples Can Be Found at:
# https://github.com/jerewill-cisco?tab=repositories
# https://github.com/bywhite/tf-imm-pod-example-code
# https://github.com/terraform-cisco-modules/terraform-intersight-imm/tree/master/modules
# https://github.com/terraform-cisco-modules/terraform-intersight-imm/tree/master/examples

#   Set Local Environment Variables
# export TF_VAR_apikey="683e04e7756461330167c270/683e04e7756461330167c274/6876a6ea7564613101439d44"
# export TF_VAR_secretkey=`cat /Users/bywhite/Documents/Public/terraform/iac-Intersight-local/EJ-SecretKey.txt`
