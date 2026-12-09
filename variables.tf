variable "route53_vpc_association_authorizations" {
  description = <<EOT
Map of route53_vpc_association_authorizations, attributes below
Required:
    - vpc_id
    - zone_id
Optional:
    - vpc_region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    vpc_id     = string
    zone_id    = string
    vpc_region = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  # Note: 1 additional provider-side validator is enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

