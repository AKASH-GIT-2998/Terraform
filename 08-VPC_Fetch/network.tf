data "aws_vpc" "vpc_fetch" {
    filter {
      name = "tag:Env"
      values = [ "Prod" ]
    }
}

output "vpc_detail" {
  value = data.aws_vpc.vpc_fetch.id
}