variable "project" {
  description = "Project name prefix"
  type        = string
  default     = "future20"
}

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "eu-central-1"
}

variable "vpc_cidr" {
  description = "VPC CIDR"
  type        = string
  default     = "10.0.0.0/16"
}

variable "azs" {
  description = "Availability Zones to use (2)"
  type        = list(string)
  default     = ["eu-central-1a", "eu-central-1b"]
}

variable "public_subnet_cidrs" {
  description = "Two public subnets CIDRs"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "Two private subnets CIDRs"
  type        = list(string)
  default     = ["10.0.11.0/24", "10.0.12.0/24"]
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH into bastion (e.g. home/office IP)"
  type        = string
}

variable "key_name" {
  description = "Name for AWS key pair"
  type        = string
  default     = "future20-key"
}

variable "public_key" {
  description = "Public SSH key content (ssh-rsa ...)"
  type        = string
  sensitive   = true
}

variable "bastion_instance_type" {
  description = "Bastion instance type"
  type        = string
  default     = "t3.micro"
}

variable "app_instance_type" {
  description = "App instance type"
  type        = string
  default     = "t3.small"
}

variable "app_count" {
  description = "Number of private app instances"
  type        = number
  default     = 2
}

variable "app_root_volume_gb" {
  description = "Root volume size for app instances"
  type        = number
  default     = 30
}

variable "s3_bucket_name" {
  description = "S3 bucket name (must be globally unique)"
  type        = string
}

variable "rds_engine_version" {
  description = "Postgres engine version"
  type        = string
  default     = "14.11"
}

variable "rds_instance_class" {
  description = "RDS instance class"
  type        = string
  default     = "db.t3.micro"
}

variable "rds_allocated_storage_gb" {
  description = "RDS storage (GB)"
  type        = number
  default     = 20
}

variable "rds_db_name" {
  description = "Initial DB name"
  type        = string
  default     = "appdb"
}

variable "rds_username" {
  description = "RDS master username"
  type        = string
  default     = "appuser"
}

variable "rds_password" {
  description = "RDS master password"
  type        = string
  sensitive   = true
}
