import logging
import re

logger = logging.getLogger()
logger.setLevel(logging.INFO)


def lambda_handler(event, context):
    logger.info(f"Validate received: {event}")

    amount = event.get("amount")
    country = event.get("country", "")
    account = event.get("account", "")

    if not isinstance(amount, (int, float)) or amount <= 0:
        event["valid"] = False
        event["error"] = "amount must be a positive number"
        return event

    if not re.fullmatch(r"[A-Z]{2}", country):
        event["valid"] = False
        event["error"] = "country must be 2-letter ISO format"
        return event

    if not re.fullmatch(r"\d{4}-\d{4}", account):
        event["valid"] = False
        event["error"] = "account must match format ####-####"
        return event

    event["valid"] = True
    logger.info("Validation passed")
    return event