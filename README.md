# Banking Transaction Pipeline

Automated antifraud pipeline built with OpenTofu, AWS Lambda, Step Functions, and S3. It simulates the antifraud system of a bank: incoming transactions are validated, assessed for risk, and routed either to automatic approval or manual review.

## Architecture

The pipeline consists of 3 Lambdas orchestrated by a Step Function with one Choice state:

1. **Validate**: checks that `amount` is positive numeric, `country` is a valid 2-letter ISO code, and `account` matches the format `####-####`.
2. **RiskAssess**: computes a `risk_level`. It is set to `high` if `amount > 10000` OR `country != "MX"`. Otherwise it is `low`.
3. **Route**: writes the enriched event JSON to S3, either under `approved/` (low risk) or `review/` (high risk).

The Step Function has 6 states: Validate (Task), IsValid (Choice), RiskAssess (Task), Route (Task), Done (Succeed), InvalidInput (Fail).

## Input format

\`\`\`json
{
  "transaction_id": "tx-9912",
  "account": "1234-5678",
  "amount": 15000.00,
  "country": "MX",
  "merchant": "Amazon"
}
\`\`\`

## Deployment

\`\`\`bash
tofu init
tofu apply -auto-approve
\`\`\`

## Testing

\`\`\`bash
ARN=$(tofu output -raw state_machine_arn)
aws stepfunctions start-execution --state-machine-arn $ARN --input file://tests/approved.json
aws s3 ls s3://$(tofu output -raw bucket_name) --recursive
\`\`\`

## Cleanup

\`\`\`bash
tofu destroy -auto-approve
\`\`\`

## Tooling

- OpenTofu 1.6+
- AWS Provider ~> 5.0
- Python 3.12 runtime for Lambdas
- GitHub Actions for CI (fmt, validate, syntax check)