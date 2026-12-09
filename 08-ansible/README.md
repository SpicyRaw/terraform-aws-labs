# Hardening di server Linux su AWS con Terraform e Ansible

Terraform crea 2 istanze EC2 e il security group (SSH solo dal mio IP).
Ansible le configura: utente dedicato, SSH solo con chiave,
root disabilitato, firewalld attivo con SSH consentito.

## Cosa dimostra
- Provisioning ripetibile (Terraform) e configurazione ripetibile (Ansible)
- Idempotenza: la seconda esecuzione dà `changed=0`

## Come si usa
1. Crea la chiave: `ssh-keygen -t ed25519 -f ~/.ssh/ansible-lab`
2. Crea `terraform.tfvars` con `my_ip = "X.X.X.X/32"`
3. `terraform init && terraform apply`
4. Metti gli IP in `inventory.ini`
5. `ansible-playbook -i inventory.ini hardening.yml`
6. `terraform destroy`

## Risultato
![changed=0](docs/changed-0.png)

## Note
IP, chiavi e state non sono nel repository (vedi .gitignore).