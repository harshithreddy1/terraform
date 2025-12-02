output "pub_subnet_id_output" {
    description = "this is pub subnet id"
    value = aws_subnet.h-public.id
}

output "pvt_subnet_id_output" {
    description = "this is pvt subnet id"
    value = aws_subnet.h-private.id
}

