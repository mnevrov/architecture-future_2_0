# C4 — Container Diagram (Target, +12 мес) для «Будущее 2.0»

```mermaid
flowchart TB
  %% Границы: пользователи и домены
  subgraph Users[Пользователи]
    BO[Бизнес-пользователи - руководители, аналитики]
    Ops[Операторы клиник]
    FinOps[Финтех-аналитики/риск]
    DS[ML/DS-инженеры]
  end

  subgraph Cloud[Облако: Data Platform & Domains]
    direction TB

    %% Платформа данных (общая)
    subgraph Platform[Платформа данных - общая]
      direction TB
      LZ[Landing Zone / Объектное хранилище<br/>Bronze/Silver/Gold - Lakehouse: Iceberg/Delta]
      ORCH[Оркестрация - Airflow/Cloud Composer]
      ING[Ingest & CDC - Debezium/Fivetran/Streams]
      CATALOG[Data Catalog & Lineage]
      QUALITY[Data Quality & Contracts - SLA/SLO]
      SECURITY[IAM, ABAC/RBAC, DLP/Masking, KMS]
      SEM[Семантический слой метрик]
      PORTAL[Портал самообслуживания - витрина данных]
    end

    %% Домены
    subgraph Clinic[Домен: Клиники & Операции]
      CL_SRC[(OLTP Источники: расписания, приёмы,<br/>персонал, кабинеты)]
      CL_GOLD[Gold-модель домена - KPI клиник]
      CL_APIs[Domain APIs - контракты]
    end

    subgraph Fintech[Домен: Финтех/Банк]
      FT_SRC[(Core banking, счета, кредиты, транзакции)]
      FT_GOLD[Gold-модель домена - портфель, просрочка,<br/>скоринг-агрегаты]
      FT_APIs[Domain APIs - контракты]
      AntiFraud[Антифрод - агрегаты/сигналы]
    end

    subgraph Finance[Домен: Финансы/Коммерция]
      FIN_SRC[(ERP/учёт, P&L)]
      FIN_GOLD[Gold-модель домена - P&L, Unit-экономика]
    end

    subgraph HR[Домен: Персонал]
      HR_SRC[(HRIS, графики, ФОТ)]
      HR_GOLD[Gold-модель домена - FTE, укомплектованность]
    end

    subgraph Inv[Домен: Инвентарь & Закупки]
      INV_SRC[(WMS/закупки)]
      INV_GOLD[Gold-модель домена - оборачиваемость, SLA]
    end

    %% Домены ИИ (изолированные PHI)
    subgraph AI[Домен: ИИ-сервисы - изолированный PHI]
      PHI_STORE[(Изолированное хранилище PHI/медизображений)]
      FEAT[Feature Store - де-идентиф. агрегаты]
      MLOps[MLOps: Registry/Train/Serve]
      INFERENCE[Model Serving - REST/gRPC]
    end
  end

  %% Взаимосвязи платформы и доменов
  CL_SRC -->|CDC/Batch| ING --> LZ
  FT_SRC -->|CDC/Streams| ING
  FIN_SRC -->|Batch| ING
  HR_SRC -->|Batch| ING
  INV_SRC -->|Batch| ING

  LZ --> ORCH
  ORCH -->|ELT| CL_GOLD
  ORCH -->|ELT| FT_GOLD
  ORCH -->|ELT| FIN_GOLD
  ORCH -->|ELT| HR_GOLD
  ORCH -->|ELT| INV_GOLD

  CATALOG --- SEM
  QUALITY --- SEM
  SECURITY --- SEM

  %% Self-service
  SEM --> PORTAL
  PORTAL -->|SSO/RLS| BO
  PORTAL -->|SSO/RLS| FinOps

  %% BI
  PORTAL ---|подключение| BI[(BI-инструменты: Power BI/Looker/QuickSight)]

  %% ИИ домен (развязка с PHI)
  PHI_STORE <--> MLOps
  FEAT --> MLOps
  INFERENCE --> FT_APIs
  INFERENCE --> CL_APIs

  %% Domain APIs для обмена агрегатами
  CL_GOLD --> CL_APIs
  FT_GOLD --> FT_APIs
  FIN_GOLD --> PORTAL
  HR_GOLD --> PORTAL
  INV_GOLD --> PORTAL

  %% Доступ операторов
  Ops -->|операционная работа| CL_APIs

  %% Безопасность/каталог
  LZ --- CATALOG
  LZ --- SECURITY

  %% Ключевые бизнес-сценарии (пояснения)
  click PORTAL "Self-service: быстрая подготовка отчётности (минуты, не часы)"
  click FT_APIs "Независимое развитие финтех: доменные API, свои пайплайны"
  click CL_APIs "Независимое развитие клиник: доменные API и метрики"
  click MLOps "Независимое развитие ИИ: изоляция PHI, feature store, serving"
  click ING "Масштабирование онбординга новых бизнесов через стандартизированный ingest"
```
