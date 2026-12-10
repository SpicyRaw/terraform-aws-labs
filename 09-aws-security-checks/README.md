# 09 - AWS Security Checks

Piccolo script Python che controlla la sicurezza di un account AWS.

## Cosa fa

Per ogni bucket S3 dell'account verifica che il **Block Public Access** sia attivo.
Se un bucket non è protetto, lo segnala nel terminale.

## Requisiti

- Python 3
- `boto3`
- Credenziali AWS in **sola lettura** (policy `SecurityAudit`), configurate con `aws configure`

## Come si usa

```
python -m venv .venv
.venv\Scripts\activate
pip install boto3
python checks.py
```

## Esempio di output

```
OK: tutti i bucket hanno Block Public Access attivo
```

Se c'è un problema:

```
ATTENZIONE, bucket senza Block Public Access completo:
 - nome-del-bucket
```

## Sicurezza

- Lo script legge soltanto, non modifica nulla nell'account.
- Le credenziali non sono nel codice e non vanno mai caricate su GitHub.

## Prossimi controlli

- Utenti IAM senza MFA
- Security group con SSH aperto a tutti