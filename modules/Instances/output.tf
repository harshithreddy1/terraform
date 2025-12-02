output "pub_ec2_id" {
    description = "this is pub-ec2 id"
    value = aws_instance.web.id
}

output "pvt_ec2_id" {
    description = "this is pvt-ec2 id"
    value = aws_instance.instance.id
}

