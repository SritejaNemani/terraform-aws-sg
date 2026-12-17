resource "aws_security_group" "main" {
  name        = "${var.project}-${var.environment}-${var.sg_name}"
  description = "Allow TLS inbound traffic and outbound traffic for ${var.project} in ${var.environment} for component ${var.sg_name}"
  vpc_id      = var.vpc_id

   egress {                                  #we usually allow outbound traffic as it is generated from our instance 
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }

  tags = merge(
        var.sg_tags,
        locals.common_tags,  # we put these user tags first as we have to overwrite with standard name like below if given wrong
        {
            Name = "${var.project}-${var.environment}-${var.sg_name}"
        }
    )
  
}