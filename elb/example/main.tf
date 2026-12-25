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
          subnet_name = "sub-an2-exm-dev-test-pub-01a"
        },
        {
          subnet_name = "sub-an2-exm-dev-test-pub-01c"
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