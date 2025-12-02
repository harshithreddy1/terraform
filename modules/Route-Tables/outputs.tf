output "pub_Route_Table_id" {
    description = "this is pub route-table id"
    value = aws_route_table.h-public.id
}

output "pvt_Route_Table_id" {
    description = "this is pvt route table id"
    value = aws_route_table.h-private.id
}



