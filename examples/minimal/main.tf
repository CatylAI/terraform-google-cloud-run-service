# The smallest correct call: a service reachable only from inside Google Cloud and its load
# balancers, scaled to zero when idle, with nobody allowed to invoke it yet.
# A consumer sources the module by tag:
#   source  = "CatylAI/cloud-run-service/google"
#   version = "0.2.0"
module "api" {
  source = "../.."

  context = {
    tenant      = "acme"
    environment = "uat"
    component   = "orders"
    repo        = "orders-service"
  }
  name            = "api"
  project_id      = "acme-uat"
  region          = "us-east1"
  image           = "us-east1-docker.pkg.dev/acme-uat/apps/orders:1.0.0"
  service_account = "acme-uat-orders-api@acme-uat.iam.gserviceaccount.com"
}
