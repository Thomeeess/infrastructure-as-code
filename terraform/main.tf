provider "aws" {
  region                      = "us-east-1"
  access_key                  = "test"
  secret_key                  = "test"
  skip_requesting_account_id  = true
  skip_metadata_api_check     = true
  skip_credentials_validation = true
  endpoints {
    ec2 = "http://ip10-0-22-4-d33s7i1ntdlhbpdsdbmg-4566.direct.lab-boris.fr"
  }
}

# Générer un ID aléatoire qui change à chaque apply
resource "random_id" "instance_id" {
  byte_length = 4
  
  # Keepers force le remplacement quand ces valeurs changent
  keepers = {
    # Cette valeur changera à chaque commit grâce à timestamp()
    timestamp = timestamp()
  }
}

resource "aws_instance" "demo" {
  ami           = "ami-12345678"
  instance_type = "t2.micro"
  
  # Tags avec l'ID unique
  tags = {
    Name        = "demo-${random_id.instance_id.hex}"
    CreatedAt   = timestamp()
    Environment = "lab"
    UniqueId    = random_id.instance_id.hex
  }
}

# Outputs
output "instance_id" {
  description = "ID de l'instance EC2"
  value       = aws_instance.demo.id
}

output "instance_name" {
  description = "Nom unique de l'instance"
  value       = aws_instance.demo.tags["Name"]
}

output "unique_identifier" {
  description = "Identifiant unique de cette instance"
  value       = random_id.instance_id.hex
}
