# 09 - AWS Security Checks

Script Python (boto3) che controlla il Block Public Access su S3, sia per ogni bucket sia a livello di account.
Segnala separatamente i bucket che non riesce a verificare, per esempio per permessi mancanti.

Uso: `pip install boto3`, configura credenziali di sola lettura con `aws configure`, poi `python checks.py`.