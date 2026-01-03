locals {
  queues = {
    ignore_changes_queue = {
      description           = "ignore_changes_queue."
      hours_of_operation_id = "a9e3be37-882b-4bf0-ba38-7ff5a65218e6"
      status                = "ENABLED"
      outbound_caller_config = {
        outbound_caller_id_name      = "Jeel Gajera"
        outbound_flow_id             = "arn:aws:connect:us-east-1:501046919017:instance/e3ecf444-46cb-4dc7-907e-2b2a97ac87f3/contact-flow/f465adc7-c2cc-4aa5-a4fc-37873f95de87"
        outbound_caller_id_number_id = var.outbound_did
      }
      quick_connect_ids = []
      tags = local.tags
    }
  }
}
