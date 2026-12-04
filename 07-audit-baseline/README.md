# 07-audit-baseline

Baseline di audit su AWS con Terraform: registra le attività dell'account con CloudTrail, conserva i log cifrati e invia alert via email.

## Cosa crea

- **CloudTrail**: trail che registra gli eventi di gestione dell'account
- **S3**: bucket dei log con Block Public Access, policy dedicata e cifratura SSE-KMS
- **KMS**: chiave gestita dal lab (con alias) per cifrare i log
- **SNS**: topic degli alert con sottoscrizione email
- **EventBridge**: regola che inoltra i finding di GuardDuty al topic SNS
- **GuardDuty** (opzionale, vedi sotto)

## Scelte di progetto

L'ARN del trail è scritto a mano in `locals` invece di usare `aws_cloudtrail.audit.arn`: le policy della chiave KMS e del bucket devono citare il trail, e il trail cita chiave e bucket. Referenziarlo direttamente creerebbe una dipendenza circolare.

## GuardDuty opzionale

GuardDuty è disattivato di default (`enable_guardduty = false`) perché richiede un account AWS con piano a pagamento: sul piano Free la creazione del detector fallisce con `SubscriptionRequiredException`. Per attivarlo:

```hcl
enable_guardduty = true
```

Il percorso GuardDuty → EventBridge → SNS non è stato testato end to end per questo motivo.

## Utilizzo

```powershell
copy terraform.tfvars.example terraform.tfvars   # compila i valori
terraform init
terraform plan
terraform apply
```

Dopo l'apply, conferma l'iscrizione cliccando il link nella mail di AWS.

## Verifica

```powershell
aws cloudtrail get-trail-status --name <trail_name> --region <region>
aws s3 ls s3://<bucket_log>/AWSLogs/ --recursive
aws sns publish --topic-arn (terraform output -raw sns_topic_arn) --message "test" --region <region>
```

I log compaiono nel bucket dopo 5-15 minuti e sono cifrati con la chiave KMS (`ServerSideEncryption: aws:kms`).

## Costi e pulizia

La chiave KMS costa circa 1 $/mese, e CloudTrail e GuardDuty possono generare costi. A test finito:

```powershell
terraform destroy
```

Se il bucket contiene log e non si cancella, svuotalo prima dalla console.