import boto3
from botocore.exceptions import ClientError

s3 = boto3.client("s3")
s3control = boto3.client("s3control")
account_id = boto3.client("sts").get_caller_identity()["Account"]


def blocco_account():
    """Controlla il Block Public Access a livello di account."""
    try:
        cfg = s3control.get_public_access_block(AccountId=account_id)
        return all(cfg["PublicAccessBlockConfiguration"].values()), None
    except ClientError as e:
        codice = e.response["Error"]["Code"]
        if codice == "NoSuchPublicAccessBlockConfiguration":
            return False, None
        return False, codice  # es. AccessDenied


def controlla_bucket():
    """Restituisce (bucket non protetti, bucket non controllabili)."""
    non_protetti = []
    errori = []
    for b in s3.list_buckets()["Buckets"]:
        nome = b["Name"]
        try:
            cfg = s3.get_public_access_block(Bucket=nome)
            if not all(cfg["PublicAccessBlockConfiguration"].values()):
                non_protetti.append(nome)
        except ClientError as e:
            codice = e.response["Error"]["Code"]
            if codice == "NoSuchPublicAccessBlockConfiguration":
                non_protetti.append(nome)
            else:
                errori.append((nome, codice))
    return non_protetti, errori


if __name__ == "__main__":
    ok_account, err_account = blocco_account()
    if err_account:
        print(f"NON VERIFICABILE: blocco a livello account ({err_account})")
    elif ok_account:
        print("OK: Block Public Access attivo a livello di account")
    else:
        print("ATTENZIONE: Block Public Access non attivo a livello di account")

    non_protetti, errori = controlla_bucket()
    if non_protetti:
        print("ATTENZIONE, bucket senza Block Public Access completo:")
        for n in non_protetti:
            print(" -", n)
    else:
        print("OK: tutti i bucket hanno Block Public Access attivo")

    if errori:
        print("NON VERIFICABILI (permessi o altro errore):")
        for n, codice in errori:
            print(f" - {n}: {codice}")