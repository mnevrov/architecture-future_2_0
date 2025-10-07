aws_region           = "eu-central-1"

# Укажите свои AZ для выбранного региона
azs                  = ["eu-central-1a", "eu-central-1b"]

# Подсети (можете оставить по умолчанию)
public_subnet_cidrs  = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs = ["10.0.11.0/24", "10.0.12.0/24"]

# Разрешенный доступ по SSH на bastion — замените на ваш внешний IP с /32
allowed_ssh_cidr     = "203.0.113.25/32"

# SSH ключ (поместите ваш публичный ключ)
key_name   = "future20-key"
public_key = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIExampleYourPublicKeyGoesHere user@host"

# Имена/параметры ресурсов
project            = "future20"
s3_bucket_name     = "future20-data-bucket-unique-1234"
bastion_instance_type = "t3.micro"
app_instance_type     = "t3.small"
app_count             = 2
app_root_volume_gb    = 30

# RDS
rds_engine_version    = "14.11"
rds_instance_class    = "db.t3.micro"
rds_allocated_storage_gb = 20
rds_db_name           = "appdb"
rds_username          = "appuser"
rds_password          = "ChangeMe_Strong_Passw0rd!"
