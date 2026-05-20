import json
import logging
import os
import boto3

logger = logging.getLogger()
logger.setLevel(logging.INFO)

s3 = boto3.client("s3")
BUCKET = os.environ["BUCKET_NAME"]


def lambda_handler(event, context):
    logger.info(f"Route received: {event}")

    risk = event["risk_level"]
    folder = "review" if risk == "high" else "approved"
    key = f"{folder}/{event['transaction_id']}.json"

    s3.put_object(
        Bucket=BUCKET,
        Key=key,
        Body=json.dumps(event),
        ContentType="application/json",
    )

    event["s3_key"] = key
    logger.info(f"Stored at s3://{BUCKET}/{key}")
    return event