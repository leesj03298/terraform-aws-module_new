



# Example Code
 - Create Network Load Balancer


## Create Network Load Balancer
```HCL
module "example_elb" {
  source = "./.."
  network_load_balancer = [
    {
      tf_identifier        = "example_nlb"
      name                 = "example_nlb"
      internal             = false
      security_group_names = []
      subnet_mapping = [
        {
          subnet_name = ""
        },
        {
          subnet_name = ""
        }
      ]
      enable_cross_zone_load_balancing = false
      enable_deletion_protection       = false
      access_logs = [
        {
          enabled   = false
          prefix    = ""
          bucket_id = ""
        }
      ]
    }
  ]
}
```