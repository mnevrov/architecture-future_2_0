# Диаграмма автоматизации развертывания (IaaS + Terraform)

Нотация: **(TF)** — управляет Terraform, **(Manual)** — ручные/внешние шаги.

```mermaid
flowchart TB
  subgraph AWS[AWS Account]
    subgraph Net[VPC - 10.0.0.0/16 — TF]
      IGW[Internet Gateway — TF]
      EIP[EIP for NAT — TF]
      NAT[NAT Gateway — TF]

      subgraph PublicSubnets[Public Subnets — TF]
        PubA[Subnet Public A — TF]
        PubB[Subnet Public B — TF]
        RTpub[Public Route Table - 0.0.0.0/0 -> IGW — TF]
      end

      subgraph PrivateSubnets[Private Subnets — TF]
        PrvA[Subnet Private A — TF]
        PrvB[Subnet Private B — TF]
        RTprv[Private Route Table - 0.0.0.0/0 -> NAT — TF]
      end
    end

    subgraph Security[Security Groups — TF]
      SGBastion[SG Bastion: SSH from allowed CIDR — TF]
      SGApp[SG App: SSH only from Bastion — TF]
      SGRDS[SG RDS: 5432 only from App — TF]
    end

    subgraph Compute[EC2 — TF]
      Bastion[Bastion VM - public — TF]
      App1[App VM 1 - private — TF]
      App2[App VM 2 - private — TF]
    end

    subgraph Data[Data Layer]
      S3[S3 Bucket - versioned, encrypted — TF]
      RDS[RDS PostgreSQL, private — TF]
    end
  end

  subgraph Corp[Корп. окружение]
    DNS[Корп. DNS/домен — Manual]
    SSO[IdP/SSO интеграция — Manual/Outside]
  end

  DNS --- AWS
  SSO --- AWS

  PubA --> Bastion
  Bastion --> App1
  Bastion --> App2
  App1 --> RDS
  App2 --> RDS
  App1 --> S3
  App2 --> S3
