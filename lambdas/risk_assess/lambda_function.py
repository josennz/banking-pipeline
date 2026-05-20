import logging

logger = logging.getLogger()
logger.setLevel(logging.INFO)


def lambda_handler(event, context):
    logger.info(f"RiskAssess received: {event}")

    amount = event["amount"]
    country = event["country"]

    if amount > 10000 or country != "MX":
        event["risk_level"] = "high"
    else:
        event["risk_level"] = "low"

    logger.info(f"Risk level: {event['risk_level']}")
    return event