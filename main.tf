module "validate" {
  source        = "./modules/lambda_function"
  function_name = "${var.project_name}-validate"
  source_dir    = "${path.module}/lambdas/validate"
  role_arn      = aws_iam_role.lambda_role.arn
  bucket_name   = aws_s3_bucket.main.bucket
}

module "risk_assess" {
  source        = "./modules/lambda_function"
  function_name = "${var.project_name}-risk-assess"
  source_dir    = "${path.module}/lambdas/risk_assess"
  role_arn      = aws_iam_role.lambda_role.arn
  bucket_name   = aws_s3_bucket.main.bucket
}

module "route" {
  source        = "./modules/lambda_function"
  function_name = "${var.project_name}-route"
  source_dir    = "${path.module}/lambdas/route"
  role_arn      = aws_iam_role.lambda_role.arn
  bucket_name   = aws_s3_bucket.main.bucket
}