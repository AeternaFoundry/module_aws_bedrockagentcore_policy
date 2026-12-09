variable "bedrockagentcore_policies" {
  description = <<EOT
Map of bedrockagentcore_policies, attributes below
Required:
    - name
    - policy_engine_id
Optional:
    - description
    - region
    - validation_mode
    - definition (block):
        - cedar (optional, block):
            - statement (required)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    name             = string
    policy_engine_id = string
    description      = optional(string)
    region           = optional(string)
    validation_mode  = optional(string)
    definition = optional(list(object({
      cedar = optional(list(object({
        statement = string
      })))
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
}

