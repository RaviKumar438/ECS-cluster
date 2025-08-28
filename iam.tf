
resource "aws_iam_user" "cloud_user" {
  name = "cloud-user"
}

resource "aws_iam_user_policy" "cloud_user_policy" {
  name = "CloudUserS3Access"
  user = aws_iam_user.cloud_user.name

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "s3:GetObject",
          "s3:PutObject",
          "s3:DeleteObject",
          "s3:ListBucket",
          "s3:GetBucketLocation"
        ],
        Resource = [
        #  "arn:aws:s3:::my-terraform-state-bucket-${var.environment}-${replace(replace(replace(time_static.now.rfc3339, ":", "-"), "T", "-"), "Z", "")}",
        #  "arn:aws:s3:::my-terraform-state-bucket-${var.environment}-${replace(replace(replace(time_static.now.rfc3339, ":", "-"), "T", "-"), "Z", "")}/*"
         "arn:aws:s3:::my-terraform-state-bucket-${var.environment}-654654293022",
         "arn:aws:s3:::my-terraform-state-bucket-${var.environment}-654654293022/*"
        ]

      }
    ]
  })
}


# IAM Policy for Terraform S3 access
resource "aws_iam_policy" "terraform_s3_access" {
  name        = "TerraformS3AccessPolicy"
  description = "Policy to allow Terraform to access S3 state bucket"

  policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Action = [
          "s3:GetObject",
          "s3:ListBucket",
          "s3:HeadObject"
        ],
        Resource = [
          "arn:aws:s3:::my-terraform-state-bucket-654654293022",
          "arn:aws:s3:::my-terraform-state-bucket-654654293022/*"
        ]
      }
    ]
  })
}

# IAM Role for Terraform
resource "aws_iam_role" "terraform_role" {
  name = "TerraformExecutionRole"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [
      {
        Effect = "Allow",
        Principal = {
          Service = "ec2.amazonaws.com" # Or "lambda.amazonaws.com" or your specific service
        },
        Action = "sts:AssumeRole"
      }
    ]
  })
}

# Attach policy to role
resource "aws_iam_role_policy_attachment" "terraform_policy_attachment" {
  role       = aws_iam_role.terraform_role.name
  policy_arn = aws_iam_policy.terraform_s3_access.arn
}

# IAM Roles
resource "aws_iam_role" "ecs_instance_role" {
  name = "ecs-instance-role-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        Service = "ec2.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_instance_role" {
  role       = aws_iam_role.ecs_instance_role.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonECS_FullAccess"
}

resource "aws_iam_instance_profile" "ecs_instance" {
  name = "ecs-instance-profile-${var.environment}"
  role = aws_iam_role.ecs_instance_role.name
}

resource "aws_iam_role" "ecs_task_execution_role" {
  name = "ecs-task-execution-role-${var.environment}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17",
    Statement = [{
      Action = "sts:AssumeRole",
      Effect = "Allow",
      Principal = {
        Service = "ecs-tasks.amazonaws.com"
      }
    }]
  })
}

resource "aws_iam_role_policy_attachment" "ecs_task_execution" {
  role       = aws_iam_role.ecs_task_execution_role.name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"
}

