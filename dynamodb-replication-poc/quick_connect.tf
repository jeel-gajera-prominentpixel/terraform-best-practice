# locals {
#   quick_connects = {
#     "Jacqueline Cooper(1108)" = {
#       quick_connect_config = {
#         quick_connect_type = "USER"
#         user_config = {
#           user_id         = split(":", data.aws_connect_user.jacqueline_cooper.id)[1]
#           contact_flow_id = try(split("/", module.amazon_connect.contact_flows["ch_telesales_agent_transfer_flow"].arn)[3],null)
#         }
#       }
#       description = "Quick connect for user Jacqueline Cooper (Ext. 1108)."
#     }
#   }
# }
