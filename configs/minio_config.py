import os
from dotenv import load_dotenv

load_dotenv()

MINIO_ROOT_USER=os.getenv("MINIO_ROOT_USER")
MINIO_ROOT_PASSWORD=os.getenv("MINIO_ROOT_PASSWORD")
MINIO_ENDPOINT=os.getenv("MINIO_ENDPOINT")
MINIO_BUCKET=os.getenv("MINIO_BUCKET")

def get_storage_options():
    return {
        "key": MINIO_ROOT_USER,
        "secret": MINIO_ROOT_PASSWORD,
        "client_kwargs": {
            "endpoint_url": MINIO_ENDPOINT
        }
    }

def get_minio_bucket():
    return MINIO_BUCKET