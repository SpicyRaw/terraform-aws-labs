# terraform-aws-labs

Laboratori pratici di IaC con Terraform su AWS,realizzati durante la preparazione alla certificazione HashiCorp Terraform Associate (004).

## Laboratori

- Cartella 01-ec2-base
- Cartella 02-securitygroup-base
- Cartella 03-s3-ec2-iamrole   
- Cartella 04-modules
- Cartella 05-db-password-ephemeral
- Cartella 06-docker-nginx
- Cartella 07-audit-baseline
- Cartella 08-ansible
## Requisiti

- Terraform installato
- AWS CLI configurata con un profilo dedicato
- Un account AWS (le credenziali non sono incluse nel repository)

## Come usarli

    cd 01-ec2-base
    cd 02-securitygroup-base
    cd 03-s3-ec2-iamrole 
    cd 04-modules
    cd 05-db-password-ephemeral
    cd 06-docker-nginx
    cd 07-audit-baseline
    cd 08-ansible
    terraform init
    terraform plan
    terraform apply
    terraform destroy

## Sicurezza

Credenziali/IP, file di state e file .tfvars sono esclusi tramite .gitignore.
