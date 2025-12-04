terraform {
  backend "s3" {
    bucket = "harshith-terraform"
    key    = "harshith/reddy"
    region = "eu-north-1"
  }
}
