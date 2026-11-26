# Public, non-sensitive values: safe to commit.
# NOT here (they live outside git, see secret.auto.tfvars.example):
#   alarm_email, acm_certificate_arn
env                = "staging"
github_app_repo    = "kikidoki/lontong-fullstack-project"
tracking_base_url  = "https://staging.lontongbandung.online"
custom_domain_name = "api-staging.lontongbandung.online"

# Staging is allowed to be small and cheap.
throttle_rate  = 20
throttle_burst = 40
