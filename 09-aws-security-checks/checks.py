import boto3

s3 = boto3.client("s3")


def bucket_senza_blocco_pubblico():
    problemi = []
    for b in s3.list_buckets()["Buckets"]:
        nome = b["Name"]
        try:
            cfg = s3.get_public_access_block(Bucket=nome)
            blocchi = cfg["PublicAccessBlockConfiguration"]
            if not all(blocchi.values()):
                problemi.append(nome)
        except s3.exceptions.ClientError:
            # nessuna configurazione = non protetto
            problemi.append(nome)
    return problemi


if __name__ == "__main__":
    risultati = bucket_senza_blocco_pubblico()
    if risultati:
        print("ATTENZIONE, bucket senza Block Public Access completo:")
        for r in risultati:
            print(" -", r)
    else:
        print("OK: tutti i bucket hanno Block Public Access attivo")