resource "aws_sfn_state_machine" "pipeline" {
  name     = "${var.project_name}-sm"
  role_arn = aws_iam_role.sfn_role.arn

  definition = jsonencode({
    Comment = "Banking transaction processor"
    StartAt = "Validate"
    States = {
      Validate = {
        Type     = "Task"
        Resource = module.validate.arn
        Next     = "IsValid"
      }
      IsValid = {
        Type = "Choice"
        Choices = [
          {
            Variable      = "$.valid"
            BooleanEquals = true
            Next          = "RiskAssess"
          }
        ]
        Default = "InvalidInput"
      }
      RiskAssess = {
        Type     = "Task"
        Resource = module.risk_assess.arn
        Next     = "Route"
      }
      Route = {
        Type     = "Task"
        Resource = module.route.arn
        Next     = "Done"
      }
      Done = {
        Type = "Succeed"
      }
      InvalidInput = {
        Type  = "Fail"
        Error = "ValidationError"
        Cause = "Input failed validation"
      }
    }
  })
}