# ── S3 Bucket for Terraform State ─────────────────────────────────────────────
resource "aws_s3_bucket" "agent_storage" {
  bucket = var.agent_storage_s3_bucket

  # Prevent accidental deletion of the agent storage bucket
  lifecycle {
    prevent_destroy = true
  }

  tags = { Name = var.agent_storage_s3_bucket }
}

resource "aws_s3_bucket_public_access_block" "agent_storage" {
  bucket = aws_s3_bucket.agent_storage.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

resource "aws_s3_bucket_ownership_controls" "agent_storage" {
  bucket = aws_s3_bucket.agent_storage.id

  rule {
    object_ownership = "BucketOwnerEnforced"
  }
}
